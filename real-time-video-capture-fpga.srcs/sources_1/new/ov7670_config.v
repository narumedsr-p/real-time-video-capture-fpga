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
// Clock and Reset
input  wire clk,           // System clock (100 MHz from Basys 3)
input  wire reset,         // System reset (active high)

// Camera Configuration Interface (FPGA → OV7670)
output wire sioc,          // SCCB clock line to camera register configuration
inout  wire siod,          // SCCB bidirectional data line for camera configuration

// Status Output
output wire config_done    // Configuration complete flag
);

// Internal Wires
wire [7:0]  rom_addr;      // Current address being read from configuration ROM
wire [15:0] rom_data;      // 16-bit configuration data {Register_Addr[15:8], Register_Data[7:0]}
wire        sccb_start;    // Trigger signal to initiate SCCB transmission
wire        sccb_ready;    // Status signal indicating SCCB controller is idle/ready

// Configuration ROM instantiation
// Stores the initialization sequence and DSP calibrations for the OV7670
ov7670_rom my_rom (
    .addr(rom_addr),       // ROM Address input
    .dout(rom_data)        // 16-bit Data output
);

// Configuration Master FSM instantiation
// Controls the flow of reading from ROM and triggering the SCCB transmission
ov7670_config_master my_master (
    .clk(clk),             // System clock
    .reset(reset),         // System reset
    .sccb_ready(sccb_ready), // Ready status from SCCB controller
    .rom_addr(rom_addr),   // Current ROM address index
    .sccb_start(sccb_start), // Start transmission trigger
    .done(config_done)     // Configuration sequence finished flag
);

// SCCB Controller instantiation
// Physical driver for I2C-like serial communication to the camera
sccb_controller my_sccb (
    .clk(clk),             // System clock
    .reset(reset),         // System reset
    .start_tx(sccb_start), // Trigger transmission of 3-phase write cycle
    .reg_addr(rom_data[15:8]), // 8-bit Target register sub-address
    .reg_data(rom_data[7:0]),  // 8-bit Configuration data to write
    .ready(sccb_ready),    // Status ready flag
    .sioc(sioc),           // SCCB clock output to camera
    .siod(siod)            // SCCB data bidirectional to camera
);
endmodule