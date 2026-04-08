// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Wed Apr  8 13:08:23 2026
// Host        : LAPTOP-L8V7HB55 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/Chula/hwsyn/Project/real-time-video-capture-fpga/real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ip/ov7670_top_ov7670_capture_0_0/ov7670_top_ov7670_capture_0_0_sim_netlist.v
// Design      : ov7670_top_ov7670_capture_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "ov7670_top_ov7670_capture_0_0,ov7670_capture,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "ov7670_capture,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module ov7670_top_ov7670_capture_0_0
   (pclk,
    vsync,
    href,
    d,
    addr,
    dout,
    we);
  input pclk;
  input vsync;
  input href;
  input [7:0]d;
  output [16:0]addr;
  output [11:0]dout;
  output we;

  wire [16:0]addr;
  wire [7:0]d;
  wire [11:0]dout;
  wire href;
  wire pclk;
  wire vsync;
  wire we;

  ov7670_top_ov7670_capture_0_0_ov7670_capture inst
       (.addr(addr),
        .d(d),
        .dout(dout),
        .href(href),
        .pclk(pclk),
        .vsync(vsync),
        .we(we));
endmodule

(* ORIG_REF_NAME = "ov7670_capture" *) 
module ov7670_top_ov7670_capture_0_0_ov7670_capture
   (dout,
    addr,
    we,
    href,
    vsync,
    d,
    pclk);
  output [11:0]dout;
  output [16:0]addr;
  output we;
  input href;
  input vsync;
  input [7:0]d;
  input pclk;

  wire [16:0]addr;
  wire \addr[16]_i_1_n_0 ;
  wire \addr[3]_i_2_n_0 ;
  wire \addr_reg[11]_i_1_n_0 ;
  wire \addr_reg[11]_i_1_n_1 ;
  wire \addr_reg[11]_i_1_n_2 ;
  wire \addr_reg[11]_i_1_n_3 ;
  wire \addr_reg[11]_i_1_n_4 ;
  wire \addr_reg[11]_i_1_n_5 ;
  wire \addr_reg[11]_i_1_n_6 ;
  wire \addr_reg[11]_i_1_n_7 ;
  wire \addr_reg[15]_i_1_n_0 ;
  wire \addr_reg[15]_i_1_n_1 ;
  wire \addr_reg[15]_i_1_n_2 ;
  wire \addr_reg[15]_i_1_n_3 ;
  wire \addr_reg[15]_i_1_n_4 ;
  wire \addr_reg[15]_i_1_n_5 ;
  wire \addr_reg[15]_i_1_n_6 ;
  wire \addr_reg[15]_i_1_n_7 ;
  wire \addr_reg[16]_i_2_n_7 ;
  wire \addr_reg[3]_i_1_n_0 ;
  wire \addr_reg[3]_i_1_n_1 ;
  wire \addr_reg[3]_i_1_n_2 ;
  wire \addr_reg[3]_i_1_n_3 ;
  wire \addr_reg[3]_i_1_n_4 ;
  wire \addr_reg[3]_i_1_n_5 ;
  wire \addr_reg[3]_i_1_n_6 ;
  wire \addr_reg[3]_i_1_n_7 ;
  wire \addr_reg[7]_i_1_n_0 ;
  wire \addr_reg[7]_i_1_n_1 ;
  wire \addr_reg[7]_i_1_n_2 ;
  wire \addr_reg[7]_i_1_n_3 ;
  wire \addr_reg[7]_i_1_n_4 ;
  wire \addr_reg[7]_i_1_n_5 ;
  wire \addr_reg[7]_i_1_n_6 ;
  wire \addr_reg[7]_i_1_n_7 ;
  wire [7:0]d;
  wire [3:3]d_latch;
  wire \d_latch_reg_n_0_[10] ;
  wire \d_latch_reg_n_0_[11] ;
  wire \d_latch_reg_n_0_[8] ;
  wire \d_latch_reg_n_0_[9] ;
  wire [11:0]dout;
  wire \dout[11]_i_1_n_0 ;
  wire href;
  wire pclk;
  wire vsync;
  wire we;
  wire we_i_1_n_0;
  wire wr_hold;
  wire wr_hold_i_1_n_0;
  wire [3:0]\NLW_addr_reg[16]_i_2_CO_UNCONNECTED ;
  wire [3:1]\NLW_addr_reg[16]_i_2_O_UNCONNECTED ;

  LUT3 #(
    .INIT(8'h02)) 
    \__1/i_ 
       (.I0(href),
        .I1(vsync),
        .I2(wr_hold),
        .O(d_latch));
  LUT2 #(
    .INIT(4'h8)) 
    \addr[16]_i_1 
       (.I0(href),
        .I1(wr_hold),
        .O(\addr[16]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \addr[3]_i_2 
       (.I0(addr[0]),
        .O(\addr[3]_i_2_n_0 ));
  FDRE \addr_reg[0] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[3]_i_1_n_7 ),
        .Q(addr[0]),
        .R(vsync));
  FDRE \addr_reg[10] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[11]_i_1_n_5 ),
        .Q(addr[10]),
        .R(vsync));
  FDRE \addr_reg[11] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[11]_i_1_n_4 ),
        .Q(addr[11]),
        .R(vsync));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \addr_reg[11]_i_1 
       (.CI(\addr_reg[7]_i_1_n_0 ),
        .CO({\addr_reg[11]_i_1_n_0 ,\addr_reg[11]_i_1_n_1 ,\addr_reg[11]_i_1_n_2 ,\addr_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\addr_reg[11]_i_1_n_4 ,\addr_reg[11]_i_1_n_5 ,\addr_reg[11]_i_1_n_6 ,\addr_reg[11]_i_1_n_7 }),
        .S(addr[11:8]));
  FDRE \addr_reg[12] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[15]_i_1_n_7 ),
        .Q(addr[12]),
        .R(vsync));
  FDRE \addr_reg[13] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[15]_i_1_n_6 ),
        .Q(addr[13]),
        .R(vsync));
  FDRE \addr_reg[14] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[15]_i_1_n_5 ),
        .Q(addr[14]),
        .R(vsync));
  FDRE \addr_reg[15] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[15]_i_1_n_4 ),
        .Q(addr[15]),
        .R(vsync));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \addr_reg[15]_i_1 
       (.CI(\addr_reg[11]_i_1_n_0 ),
        .CO({\addr_reg[15]_i_1_n_0 ,\addr_reg[15]_i_1_n_1 ,\addr_reg[15]_i_1_n_2 ,\addr_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\addr_reg[15]_i_1_n_4 ,\addr_reg[15]_i_1_n_5 ,\addr_reg[15]_i_1_n_6 ,\addr_reg[15]_i_1_n_7 }),
        .S(addr[15:12]));
  FDRE \addr_reg[16] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[16]_i_2_n_7 ),
        .Q(addr[16]),
        .R(vsync));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \addr_reg[16]_i_2 
       (.CI(\addr_reg[15]_i_1_n_0 ),
        .CO(\NLW_addr_reg[16]_i_2_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_addr_reg[16]_i_2_O_UNCONNECTED [3:1],\addr_reg[16]_i_2_n_7 }),
        .S({1'b0,1'b0,1'b0,addr[16]}));
  FDRE \addr_reg[1] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[3]_i_1_n_6 ),
        .Q(addr[1]),
        .R(vsync));
  FDRE \addr_reg[2] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[3]_i_1_n_5 ),
        .Q(addr[2]),
        .R(vsync));
  FDRE \addr_reg[3] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[3]_i_1_n_4 ),
        .Q(addr[3]),
        .R(vsync));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \addr_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\addr_reg[3]_i_1_n_0 ,\addr_reg[3]_i_1_n_1 ,\addr_reg[3]_i_1_n_2 ,\addr_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\addr_reg[3]_i_1_n_4 ,\addr_reg[3]_i_1_n_5 ,\addr_reg[3]_i_1_n_6 ,\addr_reg[3]_i_1_n_7 }),
        .S({addr[3:1],\addr[3]_i_2_n_0 }));
  FDRE \addr_reg[4] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[7]_i_1_n_7 ),
        .Q(addr[4]),
        .R(vsync));
  FDRE \addr_reg[5] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[7]_i_1_n_6 ),
        .Q(addr[5]),
        .R(vsync));
  FDRE \addr_reg[6] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[7]_i_1_n_5 ),
        .Q(addr[6]),
        .R(vsync));
  FDRE \addr_reg[7] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[7]_i_1_n_4 ),
        .Q(addr[7]),
        .R(vsync));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \addr_reg[7]_i_1 
       (.CI(\addr_reg[3]_i_1_n_0 ),
        .CO({\addr_reg[7]_i_1_n_0 ,\addr_reg[7]_i_1_n_1 ,\addr_reg[7]_i_1_n_2 ,\addr_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\addr_reg[7]_i_1_n_4 ,\addr_reg[7]_i_1_n_5 ,\addr_reg[7]_i_1_n_6 ,\addr_reg[7]_i_1_n_7 }),
        .S(addr[7:4]));
  FDRE \addr_reg[8] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[11]_i_1_n_7 ),
        .Q(addr[8]),
        .R(vsync));
  FDRE \addr_reg[9] 
       (.C(pclk),
        .CE(\addr[16]_i_1_n_0 ),
        .D(\addr_reg[11]_i_1_n_6 ),
        .Q(addr[9]),
        .R(vsync));
  FDRE \d_latch_reg[10] 
       (.C(pclk),
        .CE(d_latch),
        .D(d[2]),
        .Q(\d_latch_reg_n_0_[10] ),
        .R(1'b0));
  FDRE \d_latch_reg[11] 
       (.C(pclk),
        .CE(d_latch),
        .D(d[3]),
        .Q(\d_latch_reg_n_0_[11] ),
        .R(1'b0));
  FDRE \d_latch_reg[8] 
       (.C(pclk),
        .CE(d_latch),
        .D(d[0]),
        .Q(\d_latch_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \d_latch_reg[9] 
       (.C(pclk),
        .CE(d_latch),
        .D(d[1]),
        .Q(\d_latch_reg_n_0_[9] ),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h08)) 
    \dout[11]_i_1 
       (.I0(wr_hold),
        .I1(href),
        .I2(vsync),
        .O(\dout[11]_i_1_n_0 ));
  FDRE \dout_reg[0] 
       (.C(pclk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d[0]),
        .Q(dout[0]),
        .R(1'b0));
  FDRE \dout_reg[10] 
       (.C(pclk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(\d_latch_reg_n_0_[10] ),
        .Q(dout[10]),
        .R(1'b0));
  FDRE \dout_reg[11] 
       (.C(pclk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(\d_latch_reg_n_0_[11] ),
        .Q(dout[11]),
        .R(1'b0));
  FDRE \dout_reg[1] 
       (.C(pclk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d[1]),
        .Q(dout[1]),
        .R(1'b0));
  FDRE \dout_reg[2] 
       (.C(pclk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d[2]),
        .Q(dout[2]),
        .R(1'b0));
  FDRE \dout_reg[3] 
       (.C(pclk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d[3]),
        .Q(dout[3]),
        .R(1'b0));
  FDRE \dout_reg[4] 
       (.C(pclk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d[4]),
        .Q(dout[4]),
        .R(1'b0));
  FDRE \dout_reg[5] 
       (.C(pclk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d[5]),
        .Q(dout[5]),
        .R(1'b0));
  FDRE \dout_reg[6] 
       (.C(pclk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d[6]),
        .Q(dout[6]),
        .R(1'b0));
  FDRE \dout_reg[7] 
       (.C(pclk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d[7]),
        .Q(dout[7]),
        .R(1'b0));
  FDRE \dout_reg[8] 
       (.C(pclk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(\d_latch_reg_n_0_[8] ),
        .Q(dout[8]),
        .R(1'b0));
  FDRE \dout_reg[9] 
       (.C(pclk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(\d_latch_reg_n_0_[9] ),
        .Q(dout[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hCCA0)) 
    we_i_1
       (.I0(wr_hold),
        .I1(we),
        .I2(href),
        .I3(vsync),
        .O(we_i_1_n_0));
  FDRE we_reg
       (.C(pclk),
        .CE(1'b1),
        .D(we_i_1_n_0),
        .Q(we),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h06)) 
    wr_hold_i_1
       (.I0(wr_hold),
        .I1(href),
        .I2(vsync),
        .O(wr_hold_i_1_n_0));
  FDRE wr_hold_reg
       (.C(pclk),
        .CE(1'b1),
        .D(wr_hold_i_1_n_0),
        .Q(wr_hold),
        .R(1'b0));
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
