// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue May 12 13:27:47 2026
// Host        : LAPTOP-L8V7HB55 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               d:/Chula/hwsyn/Project_fin/Real-Time-Video-Capture-FPGA/real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ip/ov7670_top_vga_controller_0_0/ov7670_top_vga_controller_0_0_stub.v
// Design      : ov7670_top_vga_controller_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "ov7670_top_vga_controller_0_0,vga_controller,{}" *) (* CORE_GENERATION_INFO = "ov7670_top_vga_controller_0_0,vga_controller,{x_ipProduct=Vivado 2025.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=vga_controller,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "module_ref" *) (* X_CORE_INFO = "vga_controller,Vivado 2025.2" *) 
module ov7670_top_vga_controller_0_0(pix_clk, reset, hsync, vsync, vga_rgb, frame_addr, 
  frame_pixel)
/* synthesis syn_black_box black_box_pad_pin="reset,hsync,vsync,vga_rgb[11:0],frame_addr[16:0],frame_pixel[11:0]" */
/* synthesis syn_force_seq_prim="pix_clk" */;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 pix_clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pix_clk, ASSOCIATED_RESET reset, FREQ_HZ 25175644, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input pix_clk /* synthesis syn_isclock = 1 */;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input reset;
  output hsync;
  output vsync;
  output [11:0]vga_rgb;
  output [16:0]frame_addr;
  input [11:0]frame_pixel;
endmodule
