//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
//Date        : Sun Apr  5 14:03:58 2026
//Host        : iHC-ITUHQ5107 running 64-bit major release  (build 9200)
//Command     : generate_target ov7670_top.bd
//Design      : ov7670_top
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "ov7670_top,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=ov7670_top,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=8,numReposBlks=8,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=4,numPkgbdBlks=0,bdsource=USER,da_board_cnt=2,da_clkrst_cnt=1,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "ov7670_top.hwdef" *) 
module ov7670_top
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

  wire [11:0]blk_mem_gen_0_doutb;
  wire clk;
  wire clk_wiz_0_clk_out1;
  wire [7:0]d;
  wire done;
  wire href_cam;
  wire hsync_vga;
  wire [11:0]image_filter_0_o_pixel;
  wire [1:0]mode;
  wire [16:0]ov7670_capture_0_addr;
  wire [11:0]ov7670_capture_0_dout;
  wire ov7670_capture_0_we;
  wire pclk;
  wire [0:0]pwdn;
  wire rst;
  wire [0:0]rst_cam;
  wire sioc;
  wire siod;
  wire [16:0]vga_controller_0_frame_addr;
  wire [11:0]vga_rgb;
  wire vsync_cam;
  wire vsync_vga;
  wire xclk;

  ov7670_top_blk_mem_gen_0_2 blk_mem_gen_0
       (.addra(ov7670_capture_0_addr),
        .addrb(vga_controller_0_frame_addr),
        .clka(pclk),
        .clkb(clk_wiz_0_clk_out1),
        .dina(ov7670_capture_0_dout),
        .doutb(blk_mem_gen_0_doutb),
        .wea(ov7670_capture_0_we));
  ov7670_top_clk_wiz_0_1 clk_wiz_0
       (.clk_in1(clk),
        .clk_out1(clk_wiz_0_clk_out1),
        .clk_out2(xclk),
        .reset(rst));
  ov7670_top_image_filter_0_0 image_filter_0
       (.i_pixel(blk_mem_gen_0_doutb),
        .mode(mode),
        .o_pixel(image_filter_0_o_pixel));
  ov7670_top_ov7670_capture_0_0 ov7670_capture_0
       (.addr(ov7670_capture_0_addr),
        .d(d),
        .dout(ov7670_capture_0_dout),
        .href(href_cam),
        .pclk(pclk),
        .vsync(vsync_cam),
        .we(ov7670_capture_0_we));
  ov7670_top_ov7670_config_0_0 ov7670_config_0
       (.clk(clk),
        .config_done(done),
        .reset(rst),
        .sioc(sioc),
        .siod(siod));
  ov7670_top_vga_controller_0_0 vga_controller_0
       (.frame_addr(vga_controller_0_frame_addr),
        .frame_pixel(image_filter_0_o_pixel),
        .hsync(hsync_vga),
        .pix_clk(clk_wiz_0_clk_out1),
        .reset(rst),
        .vga_rgb(vga_rgb),
        .vsync(vsync_vga));
  ov7670_top_xlconstant_0_0 xlconstant_0
       (.dout(pwdn));
  ov7670_top_xlconstant_1_0 xlconstant_1
       (.dout(rst_cam));
endmodule
