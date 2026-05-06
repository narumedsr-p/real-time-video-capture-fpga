`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Racha Hardware
// Engineer: Narumedsr Pitayachamrat, Narongwas Benjalux, Kannawich Munsak
// 
// Create Date: 04/05/2026 10:56:41 AM
// Design Name: OV7670-Config
// Module Name: ov7670-config
// Project Name: Real-Time-Video-Capture-FPGA
// Target Devices: Xilinx Artix-7 Basys3
// Tool Versions: Vivado 2025.2
// Description: Top-level wrapper module for the OV7670 configuration subsystem. 
//              It integrates the configuration ROM, the master state machine, 
//              and the SCCB physical driver into a single cohesive unit. 
//              This module abstracts the complexity of the I2C-like communication, 
//              automatically executing the complete camera setup sequence upon 
//              system reset and asserting the 'config_done' flag when finished.
// Dependencies: ov7670_rom, sccb_controller, ov7670_config_master
// 
// Revision:
// Revision 0.01 - File Created
// Revision 0.02 - Release1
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
        .dout(rom_data)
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
