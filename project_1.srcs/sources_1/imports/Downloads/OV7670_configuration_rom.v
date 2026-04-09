`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/08/2026 04:48:28 AM
// Design Name: 
// Module Name: OV7670_configuration_rom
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


module OV7670_config_rom(
    input wire clk,
    input wire [7:0] addr,
    output reg [15:0] dout
    );
    //FFFF is end of rom, FFF0 is delay
    always @(posedge clk) begin
        case (addr)
            8'd0:  dout = 16'h1280; // Reset กล้อง [cite: 80, 147]
            8'd1:  dout = 16'h1214; // COM7: QVGA + RGB Output [cite: 81, 149]
            8'd2:  dout = 16'h1101; // CLKRC: Internal Clock [cite: 82, 150]
            8'd3:  dout = 16'h40D0; // COM15: RGB444 + Full Range [cite: 83, 154]
            8'd4:  dout = 16'h8C02; // RGB444 Enable [cite: 84, 195]
            8'd5:  dout = 16'h4208; // COM17: เปิด Color Bar [cite: 85, 195]
            8'd6:  dout = 16'h1711; // HSTART [cite: 86]
            8'd7:  dout = 16'h1861; // HSTOP [cite: 87]
            8'd8:  dout = 16'h32A4; // HREF [cite: 88]
            8'd9:  dout = 16'h1903; // VSTART [cite: 89]
            8'd10: dout = 16'h1A7B; // VSTOP [cite: 90]
            8'd11: dout = 16'h0C00; // COM3 [cite: 91]
            8'd12: dout = 16'h3E00; // COM14 [cite: 92]
            8'd13: dout = 16'h13E7; // COM8: AEC, AGC, AWB [cite: 93]
            8'd14: dout = 16'h1103;
            8'd15: dout = 16'h1E20;
            default: dout = 16'hFFFF; // จบการทำงาน [cite: 94]
        endcase
    
    end
endmodule
