`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/05/2026 09:25:04 AM
// Design Name: 
// Module Name: ov7670_config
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


module ov7670_config(
    input  wire clk,       
    input  wire reset,     
    output wire sioc,     
    inout  wire siod,     
    output wire config_done
);

    wire [7:0]  rom_addr;
    wire [15:0] rom_data;
    wire        sccb_start;
    wire        sccb_ready;

    ov7670_rom my_rom (
        .addr(rom_addr),
        .data(rom_data)
    );

    ov7670_config_master my_master (
        .clk(clk),
        .reset(reset),
        .sccb_ready(sccb_ready),
        .rom_addr(rom_addr),
        .sccb_start(sccb_start),
        .done(config_done)
    );

    sccb_controller my_sccb (
        .clk(clk),
        .reset(reset),
        .start_tx(sccb_start),
        .reg_addr(rom_data[15:8]),
        .reg_data(rom_data[7:0]),
        .ready(sccb_ready),
        .sioc(sioc),
        .siod(siod)
    );
endmodule
