import os
from pathlib import Path

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, Timer, FallingEdge
from cocotb_tools.runner import get_runner


async def send_pixel(dut, byte1, byte2):
    dut.d.value = byte1
    await RisingEdge(dut.pclk)
    dut.d.value = byte2
    await RisingEdge(dut.pclk)

async def send_line(dut, num_pixels, byte1, byte2):
    dut.href.value = 1
    for i in range(num_pixels):
        await send_pixel(dut, byte1, byte2)
    dut.href.value = 0
    await RisingEdge(dut.pclk)

async def send_vsync(dut):
    await RisingEdge(dut.pclk)
    dut.vsync.value = 1
    for i in range(100):
        await RisingEdge(dut.pclk)
    dut.vsync.value = 0
    for i in range(200):
        await RisingEdge(dut.pclk)

async def send_frame(dut, num_lines, num_pixels, byte1, byte2):
    await send_vsync(dut)
    for i in range(num_lines):
        await send_line(dut, num_pixels, byte1, byte2)

async def setup(dut):
    cocotb.start_soon(Clock(dut.clk, 10, units="ns").start())
    cocotb.start_soon(Clock(dut.pclk, 42, units="ns").start()) 
    dut.vsync.value = 0
    dut.href.value = 0
    dut.d.value = 0
    await Timer(500, units="ns")

async def wait_for_we(dut, timeout=50):
    """Wait until we=1 or timeout"""
    for i in range(timeout):
        await RisingEdge(dut.clk)
        if dut.we.value == 1:
            return True
    return False

@cocotb.test()
async def test_vsync_reset(dut):
    """Test 1: VSYNC should reset all counters"""
    await setup(dut)
    await send_vsync(dut)
    # จำลองการส่งไปก่อน
    await send_line(dut, 8, 0xF8, 0x1F)
    await send_vsync(dut)

    # รอ CDC flip-flop 2 ชั้น น่าจะทำงานเสร็จแน่ๆ
    for i in range(4):
        await RisingEdge(dut.clk)

    assert int(dut.x_cnt.value) == 0, f"x_cnt after VSYNC expected 0, got {hex(int(dut.x_cnt.value))}"
    assert int(dut.y_cnt.value) == 0, f"y_cnt after VSYNC expected 0, got {hex(int(dut.y_cnt.value))}"
    assert int(dut.byte_phase.value) == 0, f"byte_phase after VSYNC expected 0, got {hex(int(dut.byte_phase.value))}"
    assert int(dut.we.value) == 0, f"we after VSYNC expected 0, got {hex(int(dut.we.value))}"

@cocotb.test()
async def test_pixel_assembly(dut):
    """Test 2: RGB565 to RGB444 conversion"""
    await setup(dut)
    await send_vsync(dut)

    # Mixed color: R G B ต่างกันหมด เช็คว่า bit ถูกตำแหน่ง
    # byte1=0xAC (10101_100), byte2=0x53 (010_10011)
    # R = d_latch[7:4] = 1010 = 0xA
    # G = d_latch[2:0],d_r2[7] = 100,0 = 0x8
    # B = d_r2[4:1] = 1001 = 0x9
    await send_line(dut, 2, 0xAC, 0x53)
    await wait_for_we(dut)
    assert int(dut.dout.value) == 0xA89, f"Mixed color dout expected 0xA89, got {hex(int(dut.dout.value))}"

    # Black: ทุก bit เป็น 0
    await send_vsync(dut)
    await send_line(dut, 2, 0x00, 0x00)
    await wait_for_we(dut)
    assert int(dut.dout.value) == 0x000, f"Black dout expected 0x000, got {hex(int(dut.dout.value))}"

    # White: ทุก bit เป็น 1
    await send_vsync(dut)
    await send_line(dut, 2, 0xFF, 0xFF)
    await wait_for_we(dut)
    assert int(dut.dout.value) == 0xFFF, f"White dout expected 0xFFF, got {hex(int(dut.dout.value))}"

@cocotb.test()
async def test_downsample(dut):
    """Test 3: Even line should write, odd line should skip"""
    await setup(dut)
    await send_vsync(dut)

    # Line 0 -> ต้องเขียน BRAM
    dut.href.value = 1
    await RisingEdge(dut.pclk)
    await send_pixel(dut, 0xF8, 0x00)
    found_we = await wait_for_we(dut)
    assert found_we == True, "Expected we=1 on even line"

    # จบ line 0
    dut.href.value = 0
    await RisingEdge(dut.pclk)
    await RisingEdge(dut.pclk)

    # Line 1 -> ต้องข้าม
    dut.href.value = 1
    await RisingEdge(dut.pclk)
    await send_pixel(dut, 0xF8, 0x00)

    we_found = False
    for i in range(50):
        await RisingEdge(dut.clk)
        if dut.we.value == 1:
            we_found = True
            break

    assert we_found == False, "Expected we=0 on odd line"

@cocotb.test()
async def test_address_first_pixel(dut):
    """Test 4: First pixel should write to address 0"""
    await setup(dut)
    await send_vsync(dut)

    await send_line(dut, 2, 0xF8, 0x00)
    for i in range(50):
        await RisingEdge(dut.clk)
        if dut.we.value == 1:
            assert int(dut.addr.value) == 0, f"First pixel addr expected 0, got {int(dut.addr.value)}"
            break

@cocotb.test()
async def test_address_second_line(dut):
    """Test 5: First pixel of third line (y=2) should be addr=320"""
    await setup(dut)
    await send_vsync(dut)

    # Line 0 (y=0, even) -> write
    await send_line(dut, 8, 0xF8, 0x00)
    # Line 1 (y=1, odd) -> skip
    await send_line(dut, 8, 0xF8, 0x00)
    # Line 2 (y=2, even) -> write, first pixel addr should be 320
    await send_line(dut, 2, 0xF8, 0x00)
    for i in range(50):
        await RisingEdge(dut.clk)
        if dut.we.value == 1:
            assert int(dut.addr.value) == 320, f"First pixel addr expected 320, got {int(dut.addr.value)}"
            break

@cocotb.test()
async def test_href_alignment(dut):
    """Test 6: HREF rising should reset byte_phase and x_cnt"""
    await setup(dut)
    await send_vsync(dut)

    # ส่ง 1 บรรทัด (8 pixels) จบแล้ว x_cnt จะค้าง
    await send_line(dut, 8, 0xF8, 0x00)

    dut.href.value = 1
    #PCLK ที่ 1: ส่ง High Byte
    await RisingEdge(dut.pclk)
    for i in range(3): 
        await RisingEdge(dut.clk)
        
    assert int(dut.x_cnt.value) == 0, f"After 1st PCLK expected x_cnt 0, got {int(dut.x_cnt.value)}"
    assert int(dut.byte_phase.value) == 1, f"After 1st PCLK expected phase 1, got {int(dut.byte_phase.value)}"
    #PCLK ที่ 2: ส่ง Low Byte
    await RisingEdge(dut.pclk)
    for i in range(3): 
        await RisingEdge(dut.clk)

    assert int(dut.x_cnt.value) == 1, f"After 2nd PCLK expected x_cnt 1, got {int(dut.x_cnt.value)}"
    assert int(dut.byte_phase.value) == 0, f"After 2nd PCLK expected phase 0, got {int(dut.byte_phase.value)}"

    dut.href.value = 0

@cocotb.test()
async def test_new_frame_reset(dut):
    """Test 7: New VSYNC should reset address to 0"""
    await setup(dut)
    # Frame 1
    await send_frame(dut, 4, 8, 0xF8, 0x1F)
    # Frame 2: VSYNC ใหม่ต้อง reset
    await send_vsync(dut)
    for i in range(2):
        await RisingEdge(dut.clk)
    assert int(dut.addr.value) == 0, f"addr after new VSYNC expected 0, got {int(dut.addr.value)}"
    assert int(dut.x_cnt.value) == 0, f"x_cnt after new VSYNC expected 0, got {int(dut.x_cnt.value)}"
    assert int(dut.y_cnt.value) == 0, f"y_cnt after new VSYNC expected 0, got {int(dut.y_cnt.value)}"

def runner():
    sim = os.getenv("SIM", "icarus")

    proj_path = Path(__file__).resolve().parent.parent
    sources = [proj_path / "new" / "ov7670_capture.v"]
    runner = get_runner(sim)
    runner.build(
        sources=sources,
        hdl_toplevel="ov7670_capture",
        always=True,
        waves=True,
        timescale=("1ns", "1ps"),
    )
    runner.test(
        hdl_toplevel="ov7670_capture",
        test_module=Path(__file__).stem,
        waves=True,
    )

if __name__ == "__main__":
    os.chdir(os.path.dirname(os.path.abspath(__file__)))
    runner()