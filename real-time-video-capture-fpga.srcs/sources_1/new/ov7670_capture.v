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

    reg [11:0] d_latch;
    reg wr_hold;
    
    always @(posedge pclk) begin
        if (vsync) begin
            addr <= 0;
            wr_hold <= 0;
        end else begin
            we <= 0;
            if (href) begin
                if (wr_hold == 0) begin
                    d_latch[11:8] <= d[3:0]; 
                    wr_hold <= 1;
                end else begin
                    dout <= {d_latch[11:8], d[7:0]};
                    we <= 1;
                    addr <= addr + 1; // propagate delay addr=0 will be written for sure
                    wr_hold <= 0;
                end
            end
        end
    end

endmodule
