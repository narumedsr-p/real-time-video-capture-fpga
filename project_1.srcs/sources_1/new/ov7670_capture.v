`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/05/2026 10:40:50 AM
// Design Name: 
// Module Name: ov7670_capture
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module ov7670_capture(
    input  wire pclk,
    input  wire vsync,
    input  wire href,
    input  wire [7:0] d,
    output reg  [16:0] addr,
    output reg  [11:0] dout,
    output reg  we
);
    reg [3:0] d_latch; // เก็บ 4 บิตสำหรับสีแดงจาก Byte แรก
    reg wr_hold;
    
    always @(negedge pclk) begin
        if (vsync) begin
            addr <= 0;
            wr_hold <= 0;
            we <= 0;
        end else begin
            if (href) begin
                if (wr_hold == 0) begin
                    d_latch <= d[3:0]; // เก็บ RGB444 Byte 1 (xxxxRRRR) [cite: 54, 195]
                    wr_hold <= 1;
                    we <= 0;
                end else begin
                    dout <= {d_latch, d[7:0]}; // รวมกับ Byte 2 (GGGG_BBBB) [cite: 55, 195]
                    we <= 1;
                    addr <= addr + 1;
                    wr_hold <= 0;
                end
            end else begin
                we <= 0;
                dout <= 12'h000;
                wr_hold <= 0; // เคลียร์สถานะเมื่อจบแถว ป้องกัน Byte สลับกัน
            end
        end
    end
endmodule