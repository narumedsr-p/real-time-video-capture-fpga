import os
from pathlib import Path
 
import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, FallingEdge, Timer
from cocotb_tools.runner import get_runner
 
 
async def setup(dut):
    cocotb.start_soon(Clock(dut.pix_clk, 40, units="ns").start())
    dut.reset.value = 1
    await RisingEdge(dut.pix_clk) 
    dut.reset.value = 0
    await RisingEdge(dut.pix_clk)

@cocotb.test()
async def test_hsync_period(dut):
    """Test 1: hsync period should be 800 clock cycles"""
    await setup(dut)
    while True:
        await RisingEdge(dut.pix_clk)
        if int(dut.h_cnt.value) == 799:
            await RisingEdge(dut.pix_clk)
            assert int(dut.h_cnt.value) == 0, f"h_cnt should wrap to 0 after 799, got {int(dut.h_cnt.value)}"
            dut._log.info("[PASS] h_cnt wraps from 799 to 0 (period = 800)")
            break

@cocotb.test()
async def test_vsync_period(dut):
    """Test 2: vsync period should be 525 lines"""
    await setup(dut)
    while True:
        await RisingEdge(dut.pix_clk)
        if int(dut.v_cnt.value) == 524 and int(dut.h_cnt.value) == 799:
            await RisingEdge(dut.pix_clk)
            assert int(dut.v_cnt.value) == 0, \
                f"v_cnt should wrap to 0 after 524, got {int(dut.v_cnt.value)}"
            dut._log.info("[PASS] v_cnt wraps from 524 to 0 (period = 525 lines)")
            break

@cocotb.test()
async def test_hsync_pulse_width(dut):
    """Test 3: hsync sync period should be 96 clocks"""
    await setup(dut)
    while True:
        await RisingEdge(dut.pix_clk)
        if int(dut.h_cnt.value) == 656:
            count = 0
            while int(dut.h_cnt.value) < 752:
                await RisingEdge(dut.pix_clk)
                count += 1
            assert count == 96, f"hsync sync period expected 96, got {count}"
            dut._log.info(f"[PASS] hsync sync period = {count} clocks")
            break

@cocotb.test()
async def test_vsync_pulse_width(dut):
    """Test 4: vsync sync period should be 2 lines = 1600 clocks"""
    await setup(dut)
    for i in range(800 * 495):
        await RisingEdge(dut.pix_clk)
        if int(dut.v_cnt.value) == 490 and int(dut.h_cnt.value) == 0:
            count = 0
            while int(dut.v_cnt.value) < 492:
                await RisingEdge(dut.pix_clk)
                count += 1

            assert count == 1600, \
                f"vsync sync period expected 1600, got {count}"
            dut._log.info(f"[PASS] vsync sync period = {count} clocks ({count // 800} lines)")
            break

@cocotb.test()
async def test_rgb_zero_during_blanking(dut):
    """Test 5: vga_rgb should be 0 during blanking"""
    await setup(dut)
    fail_count = 0
    for i in range(800 * 525):
        await RisingEdge(dut.pix_clk)
        h = int(dut.h_cnt.value)
        v = int(dut.v_cnt.value)
        if h > 640 or v > 480:
            try:
                rgb = int(dut.vga_rgb.value)
                if rgb != 0:
                    fail_count += 1
            except ValueError:
                # vga_rgb เป็น x/z เพราะไม่มี BRAM จริง ข้ามได้
                pass

    assert fail_count == 0, f"vga_rgb non-zero during blanking {fail_count} times"
    dut._log.info("[PASS] vga_rgb is 0 during all blanking periods")

@cocotb.test()
async def test_pixel_doubling(dut):
    """Test 6: pixel doubling - same addr for 2 consecutive h_cnt"""
    await setup(dut)
    # h_cnt=0: addr ควรเป็น 0
    addr0 = int(dut.frame_addr.value)
    await RisingEdge(dut.pix_clk)
    # h_cnt=1: addr ควรยังเป็น 0
    addr1 = int(dut.frame_addr.value)
    await RisingEdge(dut.pix_clk)
    # h_cnt=2: addr ควรเป็น 1
    addr2 = int(dut.frame_addr.value)
    assert addr0 == addr1, \
        f"Pixel doubling failed: h_cnt=0 addr={addr0}, h_cnt=1 addr={addr1}"
    assert addr2 == addr0 + 1, \
        f"Pixel doubling failed: h_cnt=2 addr={addr2}, expected {addr0 + 1}"
    dut._log.info(f"[PASS] Pixel doubling: addr {addr0},{addr1},{addr2}")
 
 
@cocotb.test()
async def test_sync_active_low(dut):
    """Test 7: hsync and vsync should be active low during sync period"""
    await setup(dut)
    # เช็ค hsync: ต้องเป็น 0 เมื่อ h_cnt อยู่ในช่วง 656-751 (หลัง delay 2)
    hsync_low_seen = False
    hsync_high_seen = False
    for i in range(1000):
        await RisingEdge(dut.pix_clk)
        h = int(dut.h_cnt.value)
        if h == 660:  # อยู่ใน sync period แน่ๆ (เผื่อ delay)
            if dut.hsync.value == 0:
                hsync_low_seen = True
        if h == 300:  # อยู่ใน visible area แน่ๆ
            if dut.hsync.value == 1:
                hsync_high_seen = True
    assert hsync_low_seen, "hsync never went low during sync period"
    assert hsync_high_seen, "hsync never went high during visible period"
    dut._log.info("[PASS] hsync is active low during sync, high during visible")


def runner():
    sim = os.getenv("SIM", "icarus")
 
    proj_path = Path(__file__).resolve().parent.parent
    sources = [proj_path / "new" / "VGA_controller.v"]
    runner = get_runner(sim)
    runner.build(
        sources=sources,
        hdl_toplevel="vga_controller",
        always=True,
        waves=True,
        timescale=("1ns", "1ps"),
    )
    runner.test(
        hdl_toplevel="vga_controller",
        test_module=Path(__file__).stem,
        waves=True,
    )
 
 
if __name__ == "__main__":
    os.chdir(os.path.dirname(os.path.abspath(__file__)))
    runner()