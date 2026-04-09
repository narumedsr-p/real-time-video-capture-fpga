`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/05/2026 12:05:41 PM
// Design Name: 
// Module Name: image_filter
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


module image_filter(
    input  wire [11:0] i_pixel,  // RGB444
    input  wire [1:0]  mode,     // SW[1:0]
    output reg  [11:0] o_pixel   // Send to VGA Controller
);
    // 1. Grayscale Approximation (R+G+B)/3
    wire [3:0] r = i_pixel[11:8];
    wire [3:0] g = i_pixel[7:4];
    wire [3:0] b = i_pixel[3:0];
    wire [3:0] gray = (r + g + b) / 3; 

    // 2. Color Inversion: max - cur
    wire [11:0] inverted = ~i_pixel;

    // 3. Thresholding: gray > half ? white : black
    wire [11:0] binary = (gray > 4'h8) ? 12'hFFF : 12'h000;

    always @(*) begin
        case(mode)
            2'b00: o_pixel = i_pixel;                // Mode 0: Original Color
            2'b01: o_pixel = {gray, gray, gray};     // Mode 1: Grayscale
            2'b10: o_pixel = inverted;               // Mode 2: Inversion (Negative)
            2'b11: o_pixel = binary;                 // Mode 3: Thresholding (Binary)
            default: o_pixel = i_pixel;
        endcase
    end
    
endmodule