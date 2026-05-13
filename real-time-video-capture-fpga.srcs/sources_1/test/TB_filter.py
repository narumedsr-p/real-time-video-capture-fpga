import os
from pathlib import Path
 
import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, FallingEdge, Timer
from cocotb_tools.runner import get_runner
 
 
@cocotb.test()
async def test_mode0_passthrough(dut):
    """Test 1: Mode 0 should pass pixel through unchanged"""
    dut.mode.value = 0
    dut.i_pixel.value = 0xF00 
    await Timer(10, units="ns")
    assert int(dut.o_pixel.value) == 0xF00
    dut.i_pixel.value = 0xABC 
    await Timer(10, units="ns")
    assert int(dut.o_pixel.value) == 0xABC
    dut._log.info("[PASS] Mode 0 passthrough")


@cocotb.test()
async def test_mode1_grayscale(dut):
    """Test 2: Mode 1 should output R=G=B=average"""
    dut.mode.value = 1
    dut.i_pixel.value = 0xFFF
    await Timer(10, units="ns")
    assert int(dut.o_pixel.value) == 0x555 or int(dut.o_pixel.value) == 0xFFF
    dut.i_pixel.value = 0x000
    await Timer(10, units="ns")
    assert int(dut.o_pixel.value) == 0x000
    dut.i_pixel.value = 0xF00
    await Timer(10, units="ns")
    gray = int(dut.o_pixel.value)
    r = (gray >> 8) & 0xF
    g = (gray >> 4) & 0xF
    b = gray & 0xF
    assert r == g == b, f"Grayscale R!=G!=B: {hex(gray)}"

    dut._log.info("[PASS] Mode 1 grayscale")


@cocotb.test()
async def test_mode2_inversion(dut):
    """Test 3: Mode 2 should invert all bits"""
    dut.mode.value = 2
    dut.i_pixel.value = 0x000    # black → white
    await Timer(10, units="ns")
    assert int(dut.o_pixel.value) == 0xFFF
    dut.i_pixel.value = 0xFFF    # white → black
    await Timer(10, units="ns")
    assert int(dut.o_pixel.value) == 0x000
    dut.i_pixel.value = 0xA5C    # mixed
    await Timer(10, units="ns")
    assert int(dut.o_pixel.value) == 0x5A3

    dut._log.info("[PASS] Mode 2 inversion")


@cocotb.test()
async def test_mode3_threshold(dut):
    """Test 4: Mode 3 should output white or black only"""
    dut.mode.value = 3
    # White pixel: gray = (F+F+F)/3 = F > 8 → white
    dut.i_pixel.value = 0xFFF
    await Timer(10, units="ns")
    assert int(dut.o_pixel.value) == 0xFFF
    # Black pixel: gray = (0+0+0)/3 = 0 < 8 → black
    dut.i_pixel.value = 0x000
    await Timer(10, units="ns")
    assert int(dut.o_pixel.value) == 0x000
    # Mid gray: gray = (8+8+8)/3 = 8 ไม่มากกว่า 8 → black
    dut.i_pixel.value = 0x888
    await Timer(10, units="ns")
    assert int(dut.o_pixel.value) == 0x000
    # Just above: gray = (9+9+9)/3 = 9 > 8 → white
    dut.i_pixel.value = 0x999
    await Timer(10, units="ns")
    assert int(dut.o_pixel.value) == 0xFFF
    dut._log.info("[PASS] Mode 3 threshold")


def runner():
    sim = os.getenv("SIM", "icarus")
 
    proj_path = Path(__file__).resolve().parent.parent
    sources = [proj_path / "new" / "image_filter.v"]
    runner = get_runner(sim)
    runner.build(
        sources=sources,
        hdl_toplevel="image_filter",
        always=True,
        waves=True,
        timescale=("1ns", "1ps"),
    )
    runner.test(
        hdl_toplevel="image_filter",
        test_module=Path(__file__).stem,
        waves=True,
    )
 
 
if __name__ == "__main__":
    os.chdir(os.path.dirname(os.path.abspath(__file__)))
    runner()