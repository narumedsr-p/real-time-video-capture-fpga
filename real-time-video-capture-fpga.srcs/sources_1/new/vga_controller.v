`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Racha Hardware
// Engineer: Narumedsr Pitayachamrat, Narongwas Benjalux, Kannawich Munsak
// 
// Create Date: 04/05/2026 10:56:41 AM
// Design Name: VGA-Controller
// Module Name: vga_controller
// Project Name: Real-Time-Video-Capture-FPGA
// Target Devices: Xilinx Artix-7 Basys3
// Tool Versions: Vivado 2025.2
// Description: Display synchronization interface. Generates industry-standard 
//              VGA timing signals (HSYNC, VSYNC) for 640x480 @ 60Hz resolution. 
//              Calculates read addresses to fetch pixel data from BRAM and 
//              drives the 12-bit RGB DAC outputs to the monitor.
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Revision 0.02 - Release1
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module vga_controller(
    input  wire pix_clk, // 25.175 MHz
    input  wire reset,
    output wire hsync,
    output wire vsync,
    output wire [11:0] vga_rgb, // RGB444
    output wire [16:0] frame_addr, // BRAM Port B (addr)
    input  wire [11:0] frame_pixel // BRAM Port B (dout)
);

    // VGA Timing Parameters (640x480 @ 60Hz)
    localparam H_VISIBLE = 640; // #pixel see in 1 rows on monitor (Active Video)
    localparam H_FRONT   = 16;  // #pixel prep after last col in row (Front Porch)
    localparam H_SYNC    = 96;  // #pixel during move from last col to first col (Sync Pulse)
    localparam H_BACK    = 48;  // #pixel prep adter move to first col (Back Porch)
    localparam H_TOTAL   = 800; // H_VISIBLE + H_FRONT + HSYNC + HBACK (Whole Line)
    // H_VISIBLE 0-639 -> video_on = true
    // H_FRONT 640-655 -> video_on = false
    // H_SYNC 656-751  -> hsync = 0
    // H_BACK 752-799  -> hsync = 1
    // 800 -> h_cnt = 0

    // Similar to Horizonal
    localparam V_VISIBLE = 480;
    localparam V_FRONT   = 10;
    localparam V_SYNC    = 2;
    localparam V_BACK    = 33;
    localparam V_TOTAL   = 525;

    reg [9:0] h_cnt = 0;
    reg [9:0] v_cnt = 0;

    // Scanning Logic
    always @(posedge pix_clk or posedge reset) begin
        if (reset) begin
            h_cnt <= 0; v_cnt <= 0;
        end else begin
            if (h_cnt < H_TOTAL - 1) h_cnt <= h_cnt + 1;
            else begin
                h_cnt <= 0;
                if (v_cnt < V_TOTAL - 1) v_cnt <= v_cnt + 1;
                else v_cnt <= 0;
            end
        end
    end

    // Pixel Doubling 2x2 from 320*240 to 640*480
    // Ex. h_cnt = 0l234567 logic_x = 00112233 repectively
    wire [8:0] logic_x = h_cnt[9:1]; 
    wire [7:0] logic_y = v_cnt[9:1];
    assign frame_addr = (logic_y * 320) + logic_x;

    // Latency Compensation
    // Delay 2 clk due to BRAM 1 clk for decode addr to data and 1 clk for Primitives Output Register
    reg [1:0] hsync_delay, vsync_delay, video_on_delay;
    wire video_on = (h_cnt < H_VISIBLE && v_cnt < V_VISIBLE);
    always @(posedge pix_clk) begin
        // ~((h_cnt >= (H_VISIBLE + H_FRONT)) && (h_cnt < (H_VISIBLE + H_FRONT + H_SYNC))) just mean is it in 656-751 (Sync Porch)
        hsync_delay    <= {hsync_delay[0],    ~((h_cnt >= (H_VISIBLE + H_FRONT)) && (h_cnt < (H_VISIBLE + H_FRONT + H_SYNC)))};
        vsync_delay    <= {vsync_delay[0],    ~((v_cnt >= (V_VISIBLE + V_FRONT)) && (v_cnt < (V_VISIBLE + V_FRONT + V_SYNC)))};
        video_on_delay <= {video_on_delay[0], video_on};
    end

    // Output Assignment
    assign hsync   = hsync_delay[1];
    assign vsync   = vsync_delay[1];
    assign vga_rgb = video_on_delay[1] ? frame_pixel : 12'h000;

endmodule
