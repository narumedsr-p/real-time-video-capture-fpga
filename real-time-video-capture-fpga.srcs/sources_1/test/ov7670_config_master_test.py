import cocotb
from cocotb.triggers import ClockCycles, RisingEdge,FallingEdge,Timer

import os
from pathlib import Path
from cocotb_tools.runner import get_runner
from cocotb.clock import Clock

@cocotb.test()
async def test_ov7670_config_master_reset(dut):
    ''' TestCase 1: Reset Behavior Test '''
    clock = Clock(dut.clk,10,unit="ns")

    cocotb.start_soon(clock.start())

    dut.reset.value = 1

    dut._log.info("Asserting reset...")

    await RisingEdge(dut.clk)
    await Timer(1,unit="ns")

    dut._log.info(f"Checking reset logic...")

    assert int(dut.rom_addr.value) == 0, f"ROM address should be 0 after reset, got {int(dut.rom_addr.value)}"
    assert int(dut.sccb_start.value) == 0, f"SCCB start should be 0 after reset, got {int(dut.sccb_start.value)}"
    assert int(dut.done.value) == 0, f"Done Variable should be 0 after reset, got {int(dut.done.value)}"

    dut._log.info("Reset logic passed")

    await FallingEdge(dut.clk)
    dut.reset.value = 0
    await Timer(5,unit="ns")

    dut._log.info("Deasserting reset...")

@cocotb.test()
async def test_ov7670_config_master_reset_async(dut):
    ''' TestCase 2: Asynchronous Reset Behavior Test '''
    clock = Clock(dut.clk,10,unit="ns")

    cocotb.start_soon(clock.start())

    dut.rom_addr.value = 166
    dut.sccb_start.value = 0
    dut.done.value = 1

    await FallingEdge(dut.clk)
    await Timer(2,unit="ns")

    dut.reset.value = 1

    dut._log.info("Asserting reset...")

    await Timer(1,unit="ns")

    dut._log.info(f"Checking reset logic...")

    assert int(dut.rom_addr.value) == 0, f"ROM address should be 0 after reset, got {int(dut.rom_addr.value)}"
    assert int(dut.sccb_start.value) == 0, f"SCCB start should be 0 after reset, got {int(dut.sccb_start.value)}"
    assert int(dut.done.value) == 0, f"Done Variable should be 0 after reset, got {int(dut.done.value)}"

    dut._log.info("Asynchronous Reset logic passed")

    await RisingEdge(dut.clk)
    dut.reset.value = 0
    await Timer(10,unit="ns")

    dut._log.info("Deasserting reset...")

@cocotb.test()
async def test_ov7670_config_master_all(dut):
    ''' TestCase 3: Comprehensive Test '''
    clock = Clock(dut.clk,10,unit="ns")

    cocotb.start_soon(clock.start())

    dut.reset.value = 1

    await RisingEdge(dut.clk)
    await Timer(1,unit="ns")


    dut.reset.value = 0

    await RisingEdge(dut.clk)

    # --- 1. Check Initial State ---
    dut._log.info(f"Testing initial state after reset...")
    dut.sccb_ready.value = 0
    dut.delay_cnt.value = 999995
    await RisingEdge(dut.clk)


    assert int(dut.rom_addr.value) == 0, f"ROM address should be 0 after reset, got {int(dut.rom_addr.value)}"
    assert int(dut.sccb_start.value) == 0, f"SCCB start should be 0 after reset, got {int(dut.sccb_start.value)}"
    assert int(dut.done.value) == 0, f"Done Variable should be 0 after reset, got {int(dut.done.value)}"

    dut.reset.value = 1
    await RisingEdge(dut.clk)
    await Timer(1,unit="ns")
    dut.reset.value = 0

    dut._log.info(f"Checking initial state passed")


    # --- 2. Transition to START ---

    dut._log.info(f"Testing transition to START state...")
    dut.sccb_ready.value = 1
    dut.delay_cnt.value = 999995
    await ClockCycles(dut.clk, 5)
    await ClockCycles(dut.clk, 2)
    await Timer(1,unit="ns")
    assert int(dut.sccb_start.value) == 1, f"SCCB start should be 1 when ready and delay_cnt is max, got {int(dut.sccb_start.value)}"

    dut._log.info(f"Checking start state passed")

    # --- 3. Transition to WAIT ---
    dut._log.info(f"Testing transition to WAIT state...")
    dut.sccb_ready.value = 0
    await RisingEdge(dut.clk)
    await Timer(1,unit="ns")
    assert int(dut.sccb_start.value) == 0, f"SCCB start should be 0 when ready is 0, got {int(dut.sccb_start.value)}"
    dut._log.info(f"Checking WAIT state passed")

    # --- 4. Sequentially Read ROM address when in WAIT state---
    dut._log.info(f"Testing sequential ROM address reading...")
    await RisingEdge(dut.clk)
    assert int(dut.rom_addr.value) == 0, f"ROM address should be 0 at start of WAIT, got {int(dut.rom_addr.value)}"
    dut._log.info(f"Checking ROM address initial value passed")

    dut._log.info(f"Testing done state...")
    dut.sccb_ready.value = 1
    dut.rom_addr.value = 166
    await RisingEdge(dut.clk)
    await RisingEdge(dut.clk)
    await Timer(1,unit="ns")
    assert int(dut.done.value) == 1, f"Done should be 1 after last ROM address is read, got {int(dut.done.value)}"
    dut._log.info(f"Checking done state passed")

    # --- 5. Check that ROM address does not increment after done ---
    dut._log.info(f"Testing if ROM address does not increment after done...")
    await RisingEdge(dut.clk)
    assert int(dut.rom_addr.value) == 166, f"ROM address should not increment after done, got {int(dut.rom_addr.value)}"
    dut._log.info(f"Checking ROM address incrementation passed")

    # --- 6. Reset back to initial state ---
    dut.reset.value = 1
    await RisingEdge(dut.clk)
    await Timer(1,unit="ns")
    dut._log.info(f"Testing reset state again...")
    assert int(dut.rom_addr.value) == 0, f"ROM address should be 0 after reset, got {int(dut.rom_addr.value)}"
    assert int(dut.sccb_start.value) == 0, f"SCCB start should be 0 after reset, got {int(dut.sccb_start.value)}"
    assert int(dut.done.value) == 0, f"Done Variable should be 0 after reset, got {int(dut.done.value)}"
    dut._log.info(f"Checking reset state passed")
    dut.reset.value = 0
    dut._log.info(f"All sequence test passed")

    await FallingEdge(dut.clk)
    await Timer(5,unit="ns")

@cocotb.test()
async def test_ov7670_config_master_all_sequence(dut):
    ''' TestCase 4: Comprehensive Test with Sequential ROM Address Reading  '''
    clock = Clock(dut.clk,10,unit="ns")

    cocotb.start_soon(clock.start())

    dut.reset.value = 1

    await RisingEdge(dut.clk)
    await Timer(1,unit="ns")

    dut.reset.value = 0

    # --- 1. Check Initial State ---
    dut._log.info(f"Testing initial state after reset...")
    dut.sccb_ready.value = 0
    dut.delay_cnt.value = int(1e6)
    await RisingEdge(dut.clk)

    assert int(dut.rom_addr.value) == 0, f"ROM address should be 0 after reset, got {int(dut.rom_addr.value)}"
    assert int(dut.sccb_start.value) == 0, f"SCCB start should be 0 after reset, got {int(dut.sccb_start.value)}"
    assert int(dut.done.value) == 0, f"Done Variable should be 0 after reset, got {int(dut.done.value)}"
    dut._log.info(f"Checking initial state passed")

    dut.reset.value = 1
    await RisingEdge(dut.clk)
    await Timer(1,unit="ns")
    dut.reset.value = 0

    dut.delay_cnt.value = 999900


    for i in range(167):

        # if i > 0:
        #     assert int(dut.delay_cnt.value) == (1000000 - 50000)

        # --- 2. Transition to START ---
        dut._log.info(f"Testing transition to START state...")
        dut.sccb_ready.value = 1
        
        while int(dut.delay_cnt.value) < int(1e6):
            await RisingEdge(dut.clk)

        await ClockCycles(dut.clk, 2)
        await Timer(1,unit="ns")
        assert int(dut.sccb_start.value) == 1, f"SCCB start should be 1 when ready and delay_cnt is max, got {int(dut.sccb_start.value)}"
        dut._log.info(f"Transition to START state passed")

        
        # --- 3. Transition to WAIT ---
        dut._log.info(f"Testing transition to WAIT state...")
        dut.sccb_ready.value = 0
        await RisingEdge(dut.clk)
        await Timer(1,unit="ns")
        assert int(dut.sccb_start.value) == 0, f"SCCB start should be 0 when ready is 0, got {int(dut.sccb_start.value)}"
        dut._log.info(f"Transition to WAIT state passed")

        # --- 4. Sequentially Read ROM address when in WAIT state---
        dut._log.info(f"Testing ROM address reading in WAIT state...")
        assert int(dut.rom_addr.value) == i, f"ROM address before increment should be {i}, got {int(dut.rom_addr.value)}"

        dut.sccb_ready.value = 0
        await RisingEdge(dut.clk)
        await Timer(1,unit="ns")
        assert int(dut.rom_addr.value) == i, f"ROM address when sccb is not ready should be {i}, got {int(dut.rom_addr.value)}"

        dut.sccb_ready.value = 1
        await RisingEdge(dut.clk)
        if i < 166:
            dut.delay_cnt.value = 999900
        await Timer(1,unit="ns")
        if i < 166:
            assert int(dut.rom_addr.value) == i + 1, f"ROM address after increment should be {i + 1}, got {int(dut.rom_addr.value)}"
            assert int(dut.done.value) == 0, f"Done should be 0 before last ROM address is read, got {int(dut.done.value)}"
            dut._log.info(f"ROM address increment passed for address {i} --> {i + 1}")


    # dut.sccb_ready.value = 1
    # dut.rom_addr.value = 166
    # await RisingEdge(dut.clk)
    dut._log.info(f"Testing transition to DONE state...")
    await RisingEdge(dut.clk)
    await Timer(1,unit="ns")
    assert int(dut.done.value) == 1, f"Done should be 1 after last ROM address is read, got {int(dut.done.value)}"
    dut._log.info(f"Done state passed")

    # --- 5. Check that ROM address does not increment after done ---
    dut._log.info(f"Testing if ROM address does not increment after done...")
    await RisingEdge(dut.clk)
    assert int(dut.rom_addr.value) == 166, f"ROM address should not increment after done, got {int(dut.rom_addr.value)}"
    dut._log.info(f"ROM address does not increment after done")

    # --- 6. Reset back to initial state ---
    dut._log.info(f"Testing reset state again...")
    dut.reset.value = 1
    await RisingEdge(dut.clk)
    await Timer(1,unit="ns")

    assert int(dut.rom_addr.value) == 0, f"ROM address should be 0 after reset, got {int(dut.rom_addr.value)}"
    assert int(dut.sccb_start.value) == 0, f"SCCB start should be 0 after reset, got {int(dut.sccb_start.value)}"
    assert int(dut.done.value) == 0, f"Done Variable should be 0 after reset, got {int(dut.done.value)}"
    dut._log.info(f"Reset state passed")
    dut.reset.value = 0

    dut._log.info(f"All sequence test passed")


def runner():
    sim = os.getenv("SIM", "icarus")

    proj_path = Path(__file__).resolve().parent.parent
    sources = [proj_path / "new" / "ov7670_config_master.v"]
    # print(f"Project path: {proj_path}")
    # print(f"Sources: {sources}")

    top_module = "ov7670_config_master"
    test_module = "ov7670_config_master_test"

    sim_build_path = Path(__file__).resolve().parent.parent / "new" / "sim_build" / top_module

    runner = get_runner(sim)

    runner.build(
        sources=sources,
        hdl_toplevel=top_module,
        build_dir=sim_build_path,
        always=True,
        waves=True,
        timescale=('1ns','1ps')
    )
    
    runner.test(
        hdl_toplevel=top_module, 
        test_module=test_module, 
        waves=True
    )

if __name__ == "__main__":
    runner()
