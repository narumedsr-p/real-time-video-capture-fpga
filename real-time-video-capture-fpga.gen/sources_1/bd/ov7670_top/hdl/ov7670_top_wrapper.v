//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
//Date        : Wed Apr  8 13:27:42 2026
//Host        : LAPTOP-L8V7HB55 running 64-bit major release  (build 9200)
//Command     : generate_target ov7670_top_wrapper.bd
//Design      : ov7670_top_wrapper
//Purpose     : IP block netlist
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
  input clk;
  input [7:0]d;
  output done;
  input href_cam;
  output hsync_vga;
  input [1:0]mode;
  input pclk;
  output [0:0]pwdn;
  input rst;
  output [0:0]rst_cam;
  output sioc;
  inout siod;
  output [11:0]vga_rgb;
  input vsync_cam;
  output vsync_vga;
  output xclk;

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

  ov7670_top ov7670_top_i
       (.clk(clk),
        .d(d),
        .done(done),
        .href_cam(href_cam),
        .hsync_vga(hsync_vga),
        .mode(mode),
        .pclk(pclk),
        .pwdn(pwdn),
        .rst(rst),
        .rst_cam(rst_cam),
        .sioc(sioc),
        .siod(siod),
        .vga_rgb(vga_rgb),
        .vsync_cam(vsync_cam),
        .vsync_vga(vsync_vga),
        .xclk(xclk));
endmodule
