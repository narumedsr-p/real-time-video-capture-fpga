// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue May 12 13:27:48 2026
// Host        : LAPTOP-L8V7HB55 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/Chula/hwsyn/Project_fin/Real-Time-Video-Capture-FPGA/real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ip/ov7670_top_image_filter_0_0/ov7670_top_image_filter_0_0_sim_netlist.v
// Design      : ov7670_top_image_filter_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "ov7670_top_image_filter_0_0,image_filter,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "image_filter,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module ov7670_top_image_filter_0_0
   (i_pixel,
    mode,
    o_pixel);
  input [11:0]i_pixel;
  input [1:0]mode;
  output [11:0]o_pixel;

  wire [3:0]gray;
  wire [3:0]gray0;
  wire [11:0]i_pixel;
  wire [1:0]mode;
  wire [11:0]o_pixel;
  wire \o_pixel[11]_INST_0_i_10_n_0 ;
  wire \o_pixel[11]_INST_0_i_11_n_0 ;
  wire \o_pixel[11]_INST_0_i_12_n_0 ;
  wire \o_pixel[11]_INST_0_i_1_n_0 ;
  wire \o_pixel[11]_INST_0_i_7_n_0 ;
  wire \o_pixel[11]_INST_0_i_8_n_0 ;
  wire \o_pixel[11]_INST_0_i_9_n_0 ;
  wire \o_pixel[8]_INST_0_i_1_n_0 ;

  LUT6 #(
    .INIT(64'hE0E0CCCC00FFFF00)) 
    \o_pixel[0]_INST_0 
       (.I0(\o_pixel[8]_INST_0_i_1_n_0 ),
        .I1(gray[0]),
        .I2(gray[3]),
        .I3(i_pixel[0]),
        .I4(mode[1]),
        .I5(mode[0]),
        .O(o_pixel[0]));
  LUT6 #(
    .INIT(64'hC0C0AAAA00FFFF00)) 
    \o_pixel[10]_INST_0 
       (.I0(gray[2]),
        .I1(\o_pixel[11]_INST_0_i_1_n_0 ),
        .I2(gray[3]),
        .I3(i_pixel[10]),
        .I4(mode[1]),
        .I5(mode[0]),
        .O(o_pixel[10]));
  LUT6 #(
    .INIT(64'hBADB5D455D4524A2)) 
    \o_pixel[10]_INST_0_i_1 
       (.I0(\o_pixel[11]_INST_0_i_7_n_0 ),
        .I1(\o_pixel[11]_INST_0_i_8_n_0 ),
        .I2(\o_pixel[11]_INST_0_i_9_n_0 ),
        .I3(\o_pixel[11]_INST_0_i_10_n_0 ),
        .I4(\o_pixel[11]_INST_0_i_11_n_0 ),
        .I5(\o_pixel[11]_INST_0_i_12_n_0 ),
        .O(gray[2]));
  LUT5 #(
    .INIT(32'h88CC0FF0)) 
    \o_pixel[11]_INST_0 
       (.I0(\o_pixel[11]_INST_0_i_1_n_0 ),
        .I1(gray[3]),
        .I2(i_pixel[11]),
        .I3(mode[1]),
        .I4(mode[0]),
        .O(o_pixel[11]));
  LUT6 #(
    .INIT(64'hFFF8FF3FFF3FFFF8)) 
    \o_pixel[11]_INST_0_i_1 
       (.I0(gray0[0]),
        .I1(gray0[1]),
        .I2(gray0[2]),
        .I3(gray[2]),
        .I4(gray[3]),
        .I5(gray0[3]),
        .O(\o_pixel[11]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \o_pixel[11]_INST_0_i_10 
       (.I0(i_pixel[9]),
        .I1(i_pixel[5]),
        .I2(i_pixel[1]),
        .O(\o_pixel[11]_INST_0_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \o_pixel[11]_INST_0_i_11 
       (.I0(i_pixel[10]),
        .I1(i_pixel[6]),
        .I2(i_pixel[2]),
        .O(\o_pixel[11]_INST_0_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \o_pixel[11]_INST_0_i_12 
       (.I0(i_pixel[7]),
        .I1(i_pixel[3]),
        .I2(i_pixel[11]),
        .O(\o_pixel[11]_INST_0_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hEFAEAAAAAAAA8A08)) 
    \o_pixel[11]_INST_0_i_2 
       (.I0(\o_pixel[11]_INST_0_i_7_n_0 ),
        .I1(\o_pixel[11]_INST_0_i_8_n_0 ),
        .I2(\o_pixel[11]_INST_0_i_9_n_0 ),
        .I3(\o_pixel[11]_INST_0_i_10_n_0 ),
        .I4(\o_pixel[11]_INST_0_i_11_n_0 ),
        .I5(\o_pixel[11]_INST_0_i_12_n_0 ),
        .O(gray[3]));
  LUT3 #(
    .INIT(8'h96)) 
    \o_pixel[11]_INST_0_i_3 
       (.I0(i_pixel[8]),
        .I1(i_pixel[4]),
        .I2(i_pixel[0]),
        .O(gray0[0]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \o_pixel[11]_INST_0_i_4 
       (.I0(i_pixel[0]),
        .I1(i_pixel[4]),
        .I2(i_pixel[8]),
        .I3(i_pixel[9]),
        .I4(i_pixel[1]),
        .I5(i_pixel[5]),
        .O(gray0[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h66696999)) 
    \o_pixel[11]_INST_0_i_5 
       (.I0(\o_pixel[11]_INST_0_i_9_n_0 ),
        .I1(\o_pixel[11]_INST_0_i_8_n_0 ),
        .I2(i_pixel[9]),
        .I3(i_pixel[5]),
        .I4(i_pixel[1]),
        .O(gray0[2]));
  LUT6 #(
    .INIT(64'h9A595965596565A6)) 
    \o_pixel[11]_INST_0_i_6 
       (.I0(\o_pixel[11]_INST_0_i_12_n_0 ),
        .I1(\o_pixel[11]_INST_0_i_10_n_0 ),
        .I2(\o_pixel[11]_INST_0_i_9_n_0 ),
        .I3(i_pixel[10]),
        .I4(i_pixel[6]),
        .I5(i_pixel[2]),
        .O(gray0[3]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \o_pixel[11]_INST_0_i_7 
       (.I0(i_pixel[11]),
        .I1(i_pixel[7]),
        .I2(i_pixel[3]),
        .O(\o_pixel[11]_INST_0_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \o_pixel[11]_INST_0_i_8 
       (.I0(i_pixel[10]),
        .I1(i_pixel[6]),
        .I2(i_pixel[2]),
        .O(\o_pixel[11]_INST_0_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h696969FF69FFFFFF)) 
    \o_pixel[11]_INST_0_i_9 
       (.I0(i_pixel[9]),
        .I1(i_pixel[1]),
        .I2(i_pixel[5]),
        .I3(i_pixel[0]),
        .I4(i_pixel[4]),
        .I5(i_pixel[8]),
        .O(\o_pixel[11]_INST_0_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hC0C0AAAA00FFFF00)) 
    \o_pixel[1]_INST_0 
       (.I0(gray[1]),
        .I1(\o_pixel[11]_INST_0_i_1_n_0 ),
        .I2(gray[3]),
        .I3(i_pixel[1]),
        .I4(mode[1]),
        .I5(mode[0]),
        .O(o_pixel[1]));
  LUT6 #(
    .INIT(64'hC0C0AAAA00FFFF00)) 
    \o_pixel[2]_INST_0 
       (.I0(gray[2]),
        .I1(\o_pixel[11]_INST_0_i_1_n_0 ),
        .I2(gray[3]),
        .I3(i_pixel[2]),
        .I4(mode[1]),
        .I5(mode[0]),
        .O(o_pixel[2]));
  LUT5 #(
    .INIT(32'h88CC0FF0)) 
    \o_pixel[3]_INST_0 
       (.I0(\o_pixel[11]_INST_0_i_1_n_0 ),
        .I1(gray[3]),
        .I2(i_pixel[3]),
        .I3(mode[1]),
        .I4(mode[0]),
        .O(o_pixel[3]));
  LUT6 #(
    .INIT(64'hE0E0CCCC00FFFF00)) 
    \o_pixel[4]_INST_0 
       (.I0(\o_pixel[8]_INST_0_i_1_n_0 ),
        .I1(gray[0]),
        .I2(gray[3]),
        .I3(i_pixel[4]),
        .I4(mode[1]),
        .I5(mode[0]),
        .O(o_pixel[4]));
  LUT6 #(
    .INIT(64'hC0C0AAAA00FFFF00)) 
    \o_pixel[5]_INST_0 
       (.I0(gray[1]),
        .I1(\o_pixel[11]_INST_0_i_1_n_0 ),
        .I2(gray[3]),
        .I3(i_pixel[5]),
        .I4(mode[1]),
        .I5(mode[0]),
        .O(o_pixel[5]));
  LUT6 #(
    .INIT(64'hC0C0AAAA00FFFF00)) 
    \o_pixel[6]_INST_0 
       (.I0(gray[2]),
        .I1(\o_pixel[11]_INST_0_i_1_n_0 ),
        .I2(gray[3]),
        .I3(i_pixel[6]),
        .I4(mode[1]),
        .I5(mode[0]),
        .O(o_pixel[6]));
  LUT5 #(
    .INIT(32'h88CC0FF0)) 
    \o_pixel[7]_INST_0 
       (.I0(\o_pixel[11]_INST_0_i_1_n_0 ),
        .I1(gray[3]),
        .I2(i_pixel[7]),
        .I3(mode[1]),
        .I4(mode[0]),
        .O(o_pixel[7]));
  LUT6 #(
    .INIT(64'hE0E0CCCC00FFFF00)) 
    \o_pixel[8]_INST_0 
       (.I0(\o_pixel[8]_INST_0_i_1_n_0 ),
        .I1(gray[0]),
        .I2(gray[3]),
        .I3(i_pixel[8]),
        .I4(mode[1]),
        .I5(mode[0]),
        .O(o_pixel[8]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hFFFF8338)) 
    \o_pixel[8]_INST_0_i_1 
       (.I0(gray0[1]),
        .I1(gray0[2]),
        .I2(gray0[3]),
        .I3(gray[3]),
        .I4(gray[2]),
        .O(\o_pixel[8]_INST_0_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF00F9FF690060FF0)) 
    \o_pixel[8]_INST_0_i_2 
       (.I0(gray0[3]),
        .I1(gray[3]),
        .I2(gray[2]),
        .I3(gray0[2]),
        .I4(gray0[1]),
        .I5(gray0[0]),
        .O(gray[0]));
  LUT6 #(
    .INIT(64'hC0C0AAAA00FFFF00)) 
    \o_pixel[9]_INST_0 
       (.I0(gray[1]),
        .I1(\o_pixel[11]_INST_0_i_1_n_0 ),
        .I2(gray[3]),
        .I3(i_pixel[9]),
        .I4(mode[1]),
        .I5(mode[0]),
        .O(o_pixel[9]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hC3BE823C)) 
    \o_pixel[9]_INST_0_i_1 
       (.I0(gray[2]),
        .I1(gray[3]),
        .I2(gray0[3]),
        .I3(gray0[2]),
        .I4(gray0[1]),
        .O(gray[1]));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
