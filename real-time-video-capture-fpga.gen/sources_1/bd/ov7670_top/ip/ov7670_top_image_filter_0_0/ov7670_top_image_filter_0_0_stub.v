// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue May 12 13:27:48 2026
// Host        : LAPTOP-L8V7HB55 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               d:/Chula/hwsyn/Project_fin/Real-Time-Video-Capture-FPGA/real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ip/ov7670_top_image_filter_0_0/ov7670_top_image_filter_0_0_stub.v
// Design      : ov7670_top_image_filter_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "ov7670_top_image_filter_0_0,image_filter,{}" *) (* CORE_GENERATION_INFO = "ov7670_top_image_filter_0_0,image_filter,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=image_filter,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "module_ref" *) (* X_CORE_INFO = "image_filter,Vivado 2025.2" *) 
module ov7670_top_image_filter_0_0(i_pixel, mode, o_pixel)
/* synthesis syn_black_box black_box_pad_pin="i_pixel[11:0],mode[1:0],o_pixel[11:0]" */;
  input [11:0]i_pixel;
  input [1:0]mode;
  output [11:0]o_pixel;
endmodule
