//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue May 12 14:30:34 2026
// Host        : LAPTOP-L8V7HB55 running 64-bit major release (build 9200)
// Command     : generate_target ov7670_top_wrapper.bd
// Design      : ov7670_top_wrapper
// Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module ov7670_top_wrapper
   (clk,
    d,
    done,
    href_cam,
    hsync_vga,
    mode,
    pclk,
    pwdn,
    rst,
    rst_cam,
    sioc,
    siod,
    vga_rgb,
    vsync_cam,
    vsync_vga,
    xclk);

  // Clock and Reset
  input clk;                  // 100 MHz system clock from Basys 3
  input rst;                  // System reset (active high)

  // Camera Data Interface (OV7670 → FPGA)
  input [7:0]d;               // 8-bit pixel data bus from camera
  input href_cam;             // Horizontal reference: high during active pixel row
  input vsync_cam;            // Vertical sync: high at start of new frame
  input pclk;                 // Pixel clock from camera (24 MHz)

  // Camera Configuration Interface (FPGA → OV7670)
  output sioc;                // SCL for camera register configuration
  inout siod;                 // SDA bidirectional for camera configuration
  output xclk;                // 24 MHz clock output to camera as input clock
  output [0:0]pwdn;           // Camera power down control
  output [0:0]rst_cam;        // Camera hardware reset
  output done;                // Configuration complete flag

  // VGA Display Output (FPGA → Monitor)
  output hsync_vga;           // VGA horizontal sync signal
  output vsync_vga;           // VGA vertical sync signal
  output [11:0]vga_rgb;       // 12-bit RGB444 pixel data to VGA DAC

  // User Input
  input [1:0]mode;            // Image filter selection via switches

  // Internal Wires
  wire clk;
  wire [7:0]d;
  wire done;
  wire href_cam;
  wire hsync_vga;
  wire [1:0]mode;
  wire pclk;
  wire [0:0]pwdn;
  wire rst;
  wire [0:0]rst_cam;
  wire sioc;
  wire siod;
  wire [11:0]vga_rgb;
  wire vsync_cam;
  wire vsync_vga;
  wire xclk;

  // Top-level module instantiation
  // Connects all subsystems: camera config, capture, BRAM, VGA, and image filter
  ov7670_top ov7670_top_i
       (.clk(clk),             // System clock 100 MHz
        .d(d),                  // Camera pixel data D[7:0]
        .done(done),            // Config done flag
        .href_cam(href_cam),    // Camera HREF signal
        .hsync_vga(hsync_vga),  // VGA horizontal sync output
        .mode(mode),            // Filter mode selection
        .pclk(pclk),            // Camera pixel clock
        .pwdn(pwdn),            // Camera power down
        .rst(rst),              // System reset
        .rst_cam(rst_cam),      // Camera reset
        .sioc(sioc),            // SCCB clock to camera
        .siod(siod),            // SCCB data to camera
        .vga_rgb(vga_rgb),      // RGB444 pixel output to VGA
        .vsync_cam(vsync_cam),  // Camera VSYNC signal
        .vsync_vga(vsync_vga),  // VGA vertical sync output
        .xclk(xclk));           // 24 MHz clock to camera
endmodule