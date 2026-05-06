`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Racha Hardware
// Engineer: Narumedsr Pitayachamrat, Narongwas Benjalux, Kannawich Munsak
// 
// Create Date: 04/05/2026 10:40:50 AM
// Design Name: OV7670-Capture
// Module Name: ov7670_capture
// Project Name: Real-Time-Video-Capture-FPGA
// Target Devices: Xilinx Artix-7 Basys3
// Tool Versions: Vivado 2025.2
// Description: Real-time video frame grabber. Handles Clock Domain Crossing (CDC) 
//              from the camera's asynchronous PCLK to the FPGA system clock. 
//              Reconstructs 2-byte pixel data, performs spatial downsampling, 
//              converts RGB565 to RGB444 via bit truncation, and writes the 
//              processed pixels to Block RAM (BRAM).
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Revision 0.02 - Release1
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module ov7670_capture(
    input  wire clk,            // Board clock 100 MHz
    input  wire pclk,           // Pixel clock from camera
    input  wire vsync,          // Vertical sync from camera
    input  wire href,           // Horizontal reference from camera
    input  wire [7:0] d,        // 8-bit data bus from camera
    output wire [16:0] addr,    // BRAM write address
    output reg  [11:0] dout,    // 12-bit RGB444 data to BRAM
    output reg  we              // Write enable for BRAM
);

    // 1. Clock Domain Crossing (CDC) & Synchronization
    reg pclk_r1, pclk_r2;
    reg vsync_r1, vsync_r2;
    reg href_r1, href_r2;
    reg [7:0] d_r1, d_r2;

    always @(posedge clk) begin
        pclk_r1 <= pclk;     pclk_r2 <= pclk_r1;
        vsync_r1 <= vsync;   vsync_r2 <= vsync_r1;
        href_r1 <= href;     href_r2 <= href_r1;
        d_r1 <= d;           d_r2 <= d_r1;
    end

    // Edge detection Trigger only on the rising edge of the synchronized PCLK
    wire pclk_rising = (pclk_r1 == 1'b1 && pclk_r2 == 1'b0);

    // 2. Image Capture & Processing Logic
    reg [9:0] x_cnt;
    reg [9:0] y_cnt;
    reg [7:0] d_latch;
    reg byte_phase;
    reg old_href;

    // Downsample coordinates by a factor of 2 (640x480 -> 320x240)
    // Shift right by 1 (divide by 2) to map into the 320x240 BRAM address space
    assign addr = (y_cnt[9:1] * 17'd320) + x_cnt[9:1];

    always @(posedge clk) begin
        if (pclk_rising) begin
            old_href <= href_r2;

            if (vsync_r2 == 1'b1) begin
                // Reset counters and byte phase during vertical blanking (start of a new frame)
                x_cnt <= 0;
                y_cnt <= 0;
                byte_phase <= 0;
                we <= 0;
            end else begin
                // Rising edge of HREF Reset byte phase and X counter at the start of a new line.
                // This forces byte alignment and prevents color shifting anomalies.
                if (old_href == 1'b0 && href_r2 == 1'b1) begin
                    byte_phase <= 0;
                    x_cnt <= 0;
                end
                
                // Falling edge of HREF Increment Y counter at the end of a line
                if (old_href == 1'b1 && href_r2 == 1'b0) begin
                    y_cnt <= y_cnt + 1;
                end

                if (href_r2 == 1'b1) begin
                    if (byte_phase == 0) begin
                        // First byte of the pixel (High byte)
                        d_latch <= d_r2;
                        byte_phase <= 1;
                        we <= 0;
                    end else begin
                        // Second byte of the pixel (Low byte)
                        byte_phase <= 0;
                        
                        // Write to BRAM only for even pixels and even lines (2x2 Downsampling)
                        if (x_cnt[0] == 0 && y_cnt[0] == 0 && x_cnt < 640 && y_cnt < 480) begin
                            // Convert 16-bit RGB565 to 12-bit RGB444 via bit truncation
                            // RGB565: R[4:0] G[5:0] B[4:0] -> RGB444: R[3:0] G[3:0] B[3:0]
                            dout <= {d_latch[7:4], d_latch[2:0], d_r2[7], d_r2[4:1]};
                            we <= 1'b1;
                        end else begin
                            we <= 0;
                        end
                        x_cnt <= x_cnt + 1;
                    end
                end else begin
                    we <= 0;
                end
            end
        end else begin
            we <= 0;
        end
    end
endmodule