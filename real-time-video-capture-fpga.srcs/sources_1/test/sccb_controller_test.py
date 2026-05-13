import cocotb
from cocotb.triggers import RisingEdge,FallingEdge,Timer

import os
from pathlib import Path
from cocotb_tools.runner import get_runner
from cocotb.clock import Clock

IDLE = 0
START = 1
SEND = 2
ACK = 3
STOP = 4
WAIT = 5


@cocotb.test()
async def sccb_controller_test_reset(dut):
    '''TestCase 1: Reset Behavior Test'''
    clock = Clock(dut.clk, 10, unit="ns")
    cocotb.start_soon(clock.start())

    dut.reset.value = 1
    await RisingEdge(dut.clk)
    await Timer(1, unit="ns")

    assert dut.ready.value == 1, "Ready should be high during reset"
    assert dut.sioc.value == 1, "SIOC should be high during reset"

@cocotb.test()
async def sccb_controller_test_reset_async(dut):
    '''TestCase 2: Asynchronous Reset Behavior Test'''
    clock = Clock(dut.clk, 10, unit="ns")
    cocotb.start_soon(clock.start())

    dut.reset.value = 1
    await Timer(1, unit="ns")

    assert dut.ready.value == 1, "Ready should be high during reset"
    assert dut.sioc.value == 1, "SIOC should be high during reset"

def get_siod_val(siod):
    """
    Pull-up Resistor Function: 
    If SIOD is 'z' (high-impedance), treat it as 1 (pulled-up).
    If SIOD is 'x' (unknown), treat it as 0
    """
    val = str(siod.value)
    if val in ['z', 'Z']:
        return 1
    elif val in ['x', 'X']:
        return 0
    return int(val)

async def sccb_protocol_monitor(dut):
    """
    Coroutine for checking Real-time SCCB Protocol
    
    """
    await RisingEdge(dut.clk)
    sioc_prev = dut.sioc.value
    siod_prev = get_siod_val(dut.siod)
    
    while True:
        await RisingEdge(dut.clk)
        
        sioc_curr = dut.sioc.value
        siod_curr = get_siod_val(dut.siod)
        
        if str(sioc_curr) not in ['x', 'X'] and str(sioc_prev) not in ['x', 'X']:
            sioc_curr_int = int(sioc_curr)
            sioc_prev_int = int(sioc_prev)
            
            # ---------------------------------------------------------
            # RULE: Data Stability & Start/Stop Condition Check
            # SIOD Data must not change while SIOC is HIGH
            # except for valid Start/Stop conditions
            # ---------------------------------------------------------
            if sioc_prev_int == 1 and sioc_curr_int == 1:
                if siod_prev != siod_curr:

                    current_state = int(dut.state.value)
                    sim_time = cocotb.utils.get_sim_time('ns')

                    if siod_prev == 1 and siod_curr == 0:

                        assert current_state == START, f"PROTOCOL VIOLATION at {sim_time} ns: Start condition detected but FSM is not in START state (current state: {current_state})"
                        dut._log.info(f"[{sim_time} ns] START condition detected")

                        
                    elif siod_prev == 0 and siod_curr == 1:

                        assert current_state == STOP, f"PROTOCOL VIOLATION at {sim_time} ns: Stop condition detected but FSM is not in STOP state (current state: {current_state})"
                        dut._log.info(f"[{sim_time} ns] STOP condition detected")
                        
                    else:
                        # If SIOD changes while SIOC is HIGH but it's not a valid Start/Stop condition, it's a protocol violation
                        assert False, f"PROTOCOL VIOLATION at {sim_time} ns: SIOD changed while SIOC is HIGH!"
                        
        sioc_prev = sioc_curr
        siod_prev = siod_curr


@cocotb.test()
async def test_sccb_controller_all(dut):
    '''TestCase 3: Comprehensive Test'''
    
    cocotb.start_soon(Clock(dut.clk, 10, unit="ns").start())
    
    cocotb.start_soon(sccb_protocol_monitor(dut))
    
    dut.reset.value = 1
    dut.start_tx.value = 0
    dut.reg_addr.value = 0x00
    dut.reg_data.value = 0x00
    
    await Timer(100, unit="ns")
    dut.reset.value = 0
    await Timer(100, unit="ns")
    await RisingEdge(dut.clk)
    
    # 3. Assert Reset Behavior
    assert dut.ready.value == 1, "TEST FAILED: ready should be 1 after reset"
    assert dut.sioc.value == 1, "TEST FAILED: sioc should be 1 (Idle) after reset"
    
    dut._log.info("Reset complete. Module is ready.")
    
    # 4. Testing Trigger (Trigger TX)
    dut.reg_addr.value = 0x12  # สมมติ Sub-address (Register: 0x12)
    dut.reg_data.value = 0x34  # สมมติ Data (Value: 0x34)
    dut.start_tx.value = 1
    
    # โมดูลใช้การนับ Clock Divider (100MHz -> 100kHz) ดังนั้นต้องรอจนกว่า ready จะตกเป็น 0
    while dut.ready.value == 1:
        await RisingEdge(dut.clk)
        
    dut.start_tx.value = 0 # Clear start_tx after triggering
    dut._log.info("Transaction started. Waiting for FSM to complete 3-phase write...")

    captured_data = []

    while dut.state.value != 2:
        await RisingEdge(dut.clk)

    # 5. wait before finished sending data ( 3 phases or ready goes back to 1 )
    for phase in range(3):
        byte_val = 0
        for _ in range(8):
            await RisingEdge(dut.sioc)
            byte_val = (byte_val << 1) | get_siod_val(dut.siod)

        captured_data.append(byte_val)

        await RisingEdge(dut.sioc)  # Wait for the next clock edge after each byte

        if phase < 2: 
            while dut.state.value != 2:
                await RisingEdge(dut.clk)


    dut._log.info(f"Captured Data: {captured_data}")

    assert captured_data[0] == 0x42, f"TEST FAILED: Expected Device Address 0x42, got {hex(captured_data[0])}"
    assert captured_data[1] == 0x12, f"TEST FAILED: Expected Register Address 0x12, got {hex(captured_data[1])}"
    assert captured_data[2] == 0x34, f"TEST FAILED: Expected Register Data 0x34, got {hex(captured_data[2])}"

    while dut.ready.value == 0:
        await RisingEdge(dut.clk)
    #     timeout_cnt += 1
    #     # ป้องกัน Infinite Loop ถ้าระบบค้าง (100kHz clock, ใช้เวลาประมานหลายหมื่นรอบ 100MHz)
    #     if timeout_cnt > 500000: 
    #         assert False, "TEST TIMEOUT: FSM did not complete transaction within expected time frame."
            
    dut._log.info("Transaction completed successfully.")
    
    # 6. Assert Bus Behavior After Transaction
    assert dut.sioc.value == 1, "TEST FAILED: sioc should be 1 after transaction completion"
    assert get_siod_val(dut.siod) == 1, "TEST FAILED: siod should be released to High after transaction completion"

    await Timer(2, unit="ns")
    dut._log.info("ALL TESTS PASSED!")

def runner():
    sim = os.getenv("SIM", "icarus")

    proj_path = Path(__file__).resolve().parent.parent
    sources = [proj_path / "new" / "sccb_controller.v"]
    # print(f"Project path: {proj_path}")
    # print(f"Sources: {sources}")

    top_module = "sccb_controller"
    test_module = "sccb_controller_test"

    runner = get_runner(sim)

    sim_build_path = Path(__file__).resolve().parent.parent / "new" / "sim_build" / top_module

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