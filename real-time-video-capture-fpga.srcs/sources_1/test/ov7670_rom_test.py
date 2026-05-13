import cocotb
from cocotb.triggers import RisingEdge,FallingEdge,Timer

import os
from pathlib import Path
from cocotb_tools.runner import get_runner
from cocotb.clock import Clock

@cocotb.test()
async def test_ov7670_rom(dut):

    testcase_file = Path(__file__).resolve().parent / "ov7670_rom_test.txt"

    with open(testcase_file, "r") as f:
        test_data = f.read().strip().splitlines()

        i = 1
        for testcase in test_data:
            addr, expected = testcase.strip().split(",")
            addr, expected = int(addr), int(expected, 16)

            dut.addr.value = addr
            await Timer(10, unit="ns")
            out = dut.dout.value.integer

            assert out == expected, f"Test case {i} failed: addr={addr}, expected={expected:#04x}, got={out:#04x}"
            i += 1
            await Timer(100, unit="ns")




def runner():
    sim = os.getenv("SIM", "icarus")

    proj_path = Path(__file__).resolve().parent.parent
    sources = [proj_path / "new" / "ov7670_rom.v"]
    # print(f"Project path: {proj_path}")
    # print(f"Sources: {sources}")

    top_module = "ov7670_rom"
    test_module = "ov7670_rom_test"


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