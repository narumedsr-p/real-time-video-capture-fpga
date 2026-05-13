// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue May 12 13:27:47 2026
// Host        : LAPTOP-L8V7HB55 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/Chula/hwsyn/Project_fin/Real-Time-Video-Capture-FPGA/real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ip/ov7670_top_vga_controller_0_0/ov7670_top_vga_controller_0_0_sim_netlist.v
// Design      : ov7670_top_vga_controller_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "ov7670_top_vga_controller_0_0,vga_controller,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "vga_controller,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module ov7670_top_vga_controller_0_0
   (pix_clk,
    reset,
    hsync,
    vsync,
    vga_rgb,
    frame_addr,
    frame_pixel);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 pix_clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pix_clk, ASSOCIATED_RESET reset, FREQ_HZ 25175644, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input pix_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input reset;
  output hsync;
  output vsync;
  output [11:0]vga_rgb;
  output [16:0]frame_addr;
  input [11:0]frame_pixel;

  wire [16:0]frame_addr;
  wire [11:0]frame_pixel;
  wire hsync;
  wire pix_clk;
  wire reset;
  wire [11:0]vga_rgb;
  wire vsync;

  ov7670_top_vga_controller_0_0_vga_controller inst
       (.frame_addr(frame_addr),
        .frame_pixel(frame_pixel),
        .hsync(hsync),
        .pix_clk(pix_clk),
        .reset(reset),
        .vga_rgb(vga_rgb),
        .vsync(vsync));
endmodule

(* ORIG_REF_NAME = "vga_controller" *) 
module ov7670_top_vga_controller_0_0_vga_controller
   (hsync,
    vsync,
    vga_rgb,
    frame_addr,
    pix_clk,
    frame_pixel,
    reset);
  output hsync;
  output vsync;
  output [11:0]vga_rgb;
  output [16:0]frame_addr;
  input pix_clk;
  input [11:0]frame_pixel;
  input reset;

  wire [16:0]frame_addr;
  wire [16:7]frame_addr0;
  wire \frame_addr[10]_INST_0_i_1_n_0 ;
  wire \frame_addr[10]_INST_0_i_1_n_1 ;
  wire \frame_addr[10]_INST_0_i_1_n_2 ;
  wire \frame_addr[10]_INST_0_i_1_n_3 ;
  wire \frame_addr[10]_INST_0_i_2_n_0 ;
  wire \frame_addr[10]_INST_0_i_3_n_0 ;
  wire \frame_addr[10]_INST_0_i_4_n_0 ;
  wire \frame_addr[10]_INST_0_n_0 ;
  wire \frame_addr[10]_INST_0_n_1 ;
  wire \frame_addr[10]_INST_0_n_2 ;
  wire \frame_addr[10]_INST_0_n_3 ;
  wire \frame_addr[14]_INST_0_i_2_n_0 ;
  wire \frame_addr[14]_INST_0_i_2_n_1 ;
  wire \frame_addr[14]_INST_0_i_2_n_2 ;
  wire \frame_addr[14]_INST_0_i_2_n_3 ;
  wire \frame_addr[14]_INST_0_i_3_n_0 ;
  wire \frame_addr[14]_INST_0_i_4_n_0 ;
  wire \frame_addr[14]_INST_0_i_5_n_0 ;
  wire \frame_addr[14]_INST_0_n_2 ;
  wire \frame_addr[14]_INST_0_n_3 ;
  wire \frame_addr[6]_INST_0_i_1_n_0 ;
  wire \frame_addr[6]_INST_0_i_2_n_0 ;
  wire \frame_addr[6]_INST_0_i_3_n_0 ;
  wire \frame_addr[6]_INST_0_n_0 ;
  wire \frame_addr[6]_INST_0_n_1 ;
  wire \frame_addr[6]_INST_0_n_2 ;
  wire \frame_addr[6]_INST_0_n_3 ;
  wire [11:0]frame_pixel;
  wire \h_cnt[4]_i_2_n_0 ;
  wire \h_cnt[6]_i_2_n_0 ;
  wire \h_cnt_reg_n_0_[0] ;
  wire hsync;
  wire [0:0]hsync_delay;
  wire [8:6]logic_x;
  wire [9:0]p_0_in;
  wire [9:0]p_0_in__0;
  wire [0:0]p_1_out;
  wire pix_clk;
  wire reset;
  wire sel;
  wire \v_cnt[1]_i_2_n_0 ;
  wire \v_cnt[1]_i_3_n_0 ;
  wire \v_cnt[2]_i_2_n_0 ;
  wire \v_cnt[3]_i_2_n_0 ;
  wire \v_cnt[5]_i_2_n_0 ;
  wire \v_cnt[7]_i_2_n_0 ;
  wire \v_cnt[8]_i_2_n_0 ;
  wire \v_cnt[9]_i_3_n_0 ;
  wire \v_cnt[9]_i_4_n_0 ;
  wire [9:1]v_cnt_reg;
  wire \v_cnt_reg_n_0_[0] ;
  wire [11:0]vga_rgb;
  wire \video_on_delay[0]_i_1_n_0 ;
  wire \video_on_delay_reg_n_0_[0] ;
  wire \video_on_delay_reg_n_0_[1] ;
  wire vsync;
  wire [0:0]vsync_delay;
  wire \vsync_delay[0]_i_1_n_0 ;
  wire \vsync_delay[0]_i_2_n_0 ;
  wire [3:2]\NLW_frame_addr[14]_INST_0_CO_UNCONNECTED ;
  wire [3:3]\NLW_frame_addr[14]_INST_0_O_UNCONNECTED ;
  wire [3:0]\NLW_frame_addr[14]_INST_0_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_frame_addr[14]_INST_0_i_1_O_UNCONNECTED ;

  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \frame_addr[10]_INST_0 
       (.CI(\frame_addr[6]_INST_0_n_0 ),
        .CO({\frame_addr[10]_INST_0_n_0 ,\frame_addr[10]_INST_0_n_1 ,\frame_addr[10]_INST_0_n_2 ,\frame_addr[10]_INST_0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(frame_addr[13:10]),
        .S(frame_addr0[13:10]));
  CARRY4 \frame_addr[10]_INST_0_i_1 
       (.CI(1'b0),
        .CO({\frame_addr[10]_INST_0_i_1_n_0 ,\frame_addr[10]_INST_0_i_1_n_1 ,\frame_addr[10]_INST_0_i_1_n_2 ,\frame_addr[10]_INST_0_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({v_cnt_reg[5:3],1'b0}),
        .O(frame_addr0[10:7]),
        .S({\frame_addr[10]_INST_0_i_2_n_0 ,\frame_addr[10]_INST_0_i_3_n_0 ,\frame_addr[10]_INST_0_i_4_n_0 ,v_cnt_reg[2]}));
  LUT2 #(
    .INIT(4'h6)) 
    \frame_addr[10]_INST_0_i_2 
       (.I0(v_cnt_reg[5]),
        .I1(v_cnt_reg[3]),
        .O(\frame_addr[10]_INST_0_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \frame_addr[10]_INST_0_i_3 
       (.I0(v_cnt_reg[4]),
        .I1(v_cnt_reg[2]),
        .O(\frame_addr[10]_INST_0_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \frame_addr[10]_INST_0_i_4 
       (.I0(v_cnt_reg[3]),
        .I1(v_cnt_reg[1]),
        .O(\frame_addr[10]_INST_0_i_4_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \frame_addr[14]_INST_0 
       (.CI(\frame_addr[10]_INST_0_n_0 ),
        .CO({\NLW_frame_addr[14]_INST_0_CO_UNCONNECTED [3:2],\frame_addr[14]_INST_0_n_2 ,\frame_addr[14]_INST_0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_frame_addr[14]_INST_0_O_UNCONNECTED [3],frame_addr[16:14]}),
        .S({1'b0,frame_addr0[16:14]}));
  CARRY4 \frame_addr[14]_INST_0_i_1 
       (.CI(\frame_addr[14]_INST_0_i_2_n_0 ),
        .CO({\NLW_frame_addr[14]_INST_0_i_1_CO_UNCONNECTED [3:2],frame_addr0[16],\NLW_frame_addr[14]_INST_0_i_1_CO_UNCONNECTED [0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_frame_addr[14]_INST_0_i_1_O_UNCONNECTED [3:1],frame_addr0[15]}),
        .S({1'b0,1'b0,1'b1,v_cnt_reg[8]}));
  CARRY4 \frame_addr[14]_INST_0_i_2 
       (.CI(\frame_addr[10]_INST_0_i_1_n_0 ),
        .CO({\frame_addr[14]_INST_0_i_2_n_0 ,\frame_addr[14]_INST_0_i_2_n_1 ,\frame_addr[14]_INST_0_i_2_n_2 ,\frame_addr[14]_INST_0_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,v_cnt_reg[8:6]}),
        .O(frame_addr0[14:11]),
        .S({v_cnt_reg[7],\frame_addr[14]_INST_0_i_3_n_0 ,\frame_addr[14]_INST_0_i_4_n_0 ,\frame_addr[14]_INST_0_i_5_n_0 }));
  LUT2 #(
    .INIT(4'h6)) 
    \frame_addr[14]_INST_0_i_3 
       (.I0(v_cnt_reg[8]),
        .I1(v_cnt_reg[6]),
        .O(\frame_addr[14]_INST_0_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \frame_addr[14]_INST_0_i_4 
       (.I0(v_cnt_reg[7]),
        .I1(v_cnt_reg[5]),
        .O(\frame_addr[14]_INST_0_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \frame_addr[14]_INST_0_i_5 
       (.I0(v_cnt_reg[6]),
        .I1(v_cnt_reg[4]),
        .O(\frame_addr[14]_INST_0_i_5_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \frame_addr[6]_INST_0 
       (.CI(1'b0),
        .CO({\frame_addr[6]_INST_0_n_0 ,\frame_addr[6]_INST_0_n_1 ,\frame_addr[6]_INST_0_n_2 ,\frame_addr[6]_INST_0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,frame_addr0[8:7],v_cnt_reg[1]}),
        .O(frame_addr[9:6]),
        .S({frame_addr0[9],\frame_addr[6]_INST_0_i_1_n_0 ,\frame_addr[6]_INST_0_i_2_n_0 ,\frame_addr[6]_INST_0_i_3_n_0 }));
  LUT2 #(
    .INIT(4'h6)) 
    \frame_addr[6]_INST_0_i_1 
       (.I0(frame_addr0[8]),
        .I1(logic_x[8]),
        .O(\frame_addr[6]_INST_0_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \frame_addr[6]_INST_0_i_2 
       (.I0(frame_addr0[7]),
        .I1(logic_x[7]),
        .O(\frame_addr[6]_INST_0_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \frame_addr[6]_INST_0_i_3 
       (.I0(v_cnt_reg[1]),
        .I1(logic_x[6]),
        .O(\frame_addr[6]_INST_0_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h000000007777777F)) 
    \h_cnt[0]_i_1 
       (.I0(logic_x[7]),
        .I1(logic_x[8]),
        .I2(logic_x[6]),
        .I3(frame_addr[5]),
        .I4(frame_addr[4]),
        .I5(\h_cnt_reg_n_0_[0] ),
        .O(p_0_in[0]));
  LUT3 #(
    .INIT(8'h28)) 
    \h_cnt[1]_i_1 
       (.I0(\h_cnt[4]_i_2_n_0 ),
        .I1(\h_cnt_reg_n_0_[0] ),
        .I2(frame_addr[0]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \h_cnt[2]_i_1 
       (.I0(\h_cnt[4]_i_2_n_0 ),
        .I1(frame_addr[0]),
        .I2(\h_cnt_reg_n_0_[0] ),
        .I3(frame_addr[1]),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \h_cnt[3]_i_1 
       (.I0(\h_cnt[4]_i_2_n_0 ),
        .I1(frame_addr[1]),
        .I2(\h_cnt_reg_n_0_[0] ),
        .I3(frame_addr[0]),
        .I4(frame_addr[2]),
        .O(p_0_in[3]));
  LUT6 #(
    .INIT(64'h2AAAAAAA80000000)) 
    \h_cnt[4]_i_1 
       (.I0(\h_cnt[4]_i_2_n_0 ),
        .I1(frame_addr[2]),
        .I2(frame_addr[0]),
        .I3(\h_cnt_reg_n_0_[0] ),
        .I4(frame_addr[1]),
        .I5(frame_addr[3]),
        .O(p_0_in[4]));
  LUT5 #(
    .INIT(32'h01FFFFFF)) 
    \h_cnt[4]_i_2 
       (.I0(frame_addr[4]),
        .I1(frame_addr[5]),
        .I2(logic_x[6]),
        .I3(logic_x[8]),
        .I4(logic_x[7]),
        .O(\h_cnt[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h2A15)) 
    \h_cnt[5]_i_1 
       (.I0(\h_cnt[6]_i_2_n_0 ),
        .I1(logic_x[8]),
        .I2(logic_x[7]),
        .I3(frame_addr[4]),
        .O(p_0_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h0BBB0444)) 
    \h_cnt[6]_i_1 
       (.I0(\h_cnt[6]_i_2_n_0 ),
        .I1(frame_addr[4]),
        .I2(logic_x[8]),
        .I3(logic_x[7]),
        .I4(frame_addr[5]),
        .O(p_0_in[6]));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \h_cnt[6]_i_2 
       (.I0(frame_addr[2]),
        .I1(frame_addr[0]),
        .I2(\h_cnt_reg_n_0_[0] ),
        .I3(frame_addr[1]),
        .I4(frame_addr[3]),
        .O(\h_cnt[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00DFDFDF00202020)) 
    \h_cnt[7]_i_1 
       (.I0(frame_addr[4]),
        .I1(\h_cnt[6]_i_2_n_0 ),
        .I2(frame_addr[5]),
        .I3(logic_x[8]),
        .I4(logic_x[7]),
        .I5(logic_x[6]),
        .O(p_0_in[7]));
  LUT6 #(
    .INIT(64'h555715550000C000)) 
    \h_cnt[8]_i_1 
       (.I0(logic_x[8]),
        .I1(logic_x[6]),
        .I2(frame_addr[4]),
        .I3(frame_addr[5]),
        .I4(\h_cnt[6]_i_2_n_0 ),
        .I5(logic_x[7]),
        .O(p_0_in[8]));
  LUT6 #(
    .INIT(64'h5557555500008000)) 
    \h_cnt[9]_i_1 
       (.I0(logic_x[7]),
        .I1(logic_x[6]),
        .I2(frame_addr[4]),
        .I3(frame_addr[5]),
        .I4(\h_cnt[6]_i_2_n_0 ),
        .I5(logic_x[8]),
        .O(p_0_in[9]));
  FDCE #(
    .INIT(1'b0)) 
    \h_cnt_reg[0] 
       (.C(pix_clk),
        .CE(1'b1),
        .CLR(reset),
        .D(p_0_in[0]),
        .Q(\h_cnt_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \h_cnt_reg[1] 
       (.C(pix_clk),
        .CE(1'b1),
        .CLR(reset),
        .D(p_0_in[1]),
        .Q(frame_addr[0]));
  FDCE #(
    .INIT(1'b0)) 
    \h_cnt_reg[2] 
       (.C(pix_clk),
        .CE(1'b1),
        .CLR(reset),
        .D(p_0_in[2]),
        .Q(frame_addr[1]));
  FDCE #(
    .INIT(1'b0)) 
    \h_cnt_reg[3] 
       (.C(pix_clk),
        .CE(1'b1),
        .CLR(reset),
        .D(p_0_in[3]),
        .Q(frame_addr[2]));
  FDCE #(
    .INIT(1'b0)) 
    \h_cnt_reg[4] 
       (.C(pix_clk),
        .CE(1'b1),
        .CLR(reset),
        .D(p_0_in[4]),
        .Q(frame_addr[3]));
  FDCE #(
    .INIT(1'b0)) 
    \h_cnt_reg[5] 
       (.C(pix_clk),
        .CE(1'b1),
        .CLR(reset),
        .D(p_0_in[5]),
        .Q(frame_addr[4]));
  FDCE #(
    .INIT(1'b0)) 
    \h_cnt_reg[6] 
       (.C(pix_clk),
        .CE(1'b1),
        .CLR(reset),
        .D(p_0_in[6]),
        .Q(frame_addr[5]));
  FDCE #(
    .INIT(1'b0)) 
    \h_cnt_reg[7] 
       (.C(pix_clk),
        .CE(1'b1),
        .CLR(reset),
        .D(p_0_in[7]),
        .Q(logic_x[6]));
  FDCE #(
    .INIT(1'b0)) 
    \h_cnt_reg[8] 
       (.C(pix_clk),
        .CE(1'b1),
        .CLR(reset),
        .D(p_0_in[8]),
        .Q(logic_x[7]));
  FDCE #(
    .INIT(1'b0)) 
    \h_cnt_reg[9] 
       (.C(pix_clk),
        .CE(1'b1),
        .CLR(reset),
        .D(p_0_in[9]),
        .Q(logic_x[8]));
  LUT6 #(
    .INIT(64'hFDDDDDDFFFFFFFFF)) 
    \hsync_delay[0]_i_1 
       (.I0(logic_x[8]),
        .I1(logic_x[7]),
        .I2(frame_addr[3]),
        .I3(frame_addr[4]),
        .I4(frame_addr[5]),
        .I5(logic_x[6]),
        .O(p_1_out));
  FDRE \hsync_delay_reg[0] 
       (.C(pix_clk),
        .CE(1'b1),
        .D(p_1_out),
        .Q(hsync_delay),
        .R(1'b0));
  FDRE \hsync_delay_reg[1] 
       (.C(pix_clk),
        .CE(1'b1),
        .D(hsync_delay),
        .Q(hsync),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \v_cnt[0]_i_1 
       (.I0(\v_cnt[1]_i_2_n_0 ),
        .I1(\v_cnt_reg_n_0_[0] ),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \v_cnt[1]_i_1 
       (.I0(\v_cnt[1]_i_2_n_0 ),
        .I1(\v_cnt_reg_n_0_[0] ),
        .I2(v_cnt_reg[1]),
        .O(p_0_in__0[1]));
  LUT6 #(
    .INIT(64'h0000002AFFFFFFFF)) 
    \v_cnt[1]_i_2 
       (.I0(\v_cnt[1]_i_3_n_0 ),
        .I1(v_cnt_reg[3]),
        .I2(v_cnt_reg[2]),
        .I3(v_cnt_reg[8]),
        .I4(v_cnt_reg[7]),
        .I5(v_cnt_reg[9]),
        .O(\v_cnt[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \v_cnt[1]_i_3 
       (.I0(v_cnt_reg[6]),
        .I1(v_cnt_reg[5]),
        .I2(v_cnt_reg[4]),
        .O(\v_cnt[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00CFCFCFAA000000)) 
    \v_cnt[2]_i_1 
       (.I0(\v_cnt[3]_i_2_n_0 ),
        .I1(\v_cnt[2]_i_2_n_0 ),
        .I2(v_cnt_reg[9]),
        .I3(v_cnt_reg[1]),
        .I4(\v_cnt_reg_n_0_[0] ),
        .I5(v_cnt_reg[2]),
        .O(p_0_in__0[2]));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \v_cnt[2]_i_2 
       (.I0(v_cnt_reg[5]),
        .I1(v_cnt_reg[6]),
        .I2(v_cnt_reg[3]),
        .I3(v_cnt_reg[4]),
        .I4(v_cnt_reg[8]),
        .I5(v_cnt_reg[7]),
        .O(\v_cnt[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0CC050D050D050D0)) 
    \v_cnt[3]_i_1 
       (.I0(v_cnt_reg[9]),
        .I1(\v_cnt[3]_i_2_n_0 ),
        .I2(v_cnt_reg[3]),
        .I3(v_cnt_reg[2]),
        .I4(v_cnt_reg[1]),
        .I5(\v_cnt_reg_n_0_[0] ),
        .O(p_0_in__0[3]));
  LUT6 #(
    .INIT(64'h00000001FFFFFFFF)) 
    \v_cnt[3]_i_2 
       (.I0(v_cnt_reg[7]),
        .I1(v_cnt_reg[8]),
        .I2(v_cnt_reg[6]),
        .I3(v_cnt_reg[5]),
        .I4(v_cnt_reg[4]),
        .I5(v_cnt_reg[9]),
        .O(\v_cnt[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h000000007FFF8000)) 
    \v_cnt[4]_i_1 
       (.I0(v_cnt_reg[1]),
        .I1(\v_cnt_reg_n_0_[0] ),
        .I2(v_cnt_reg[3]),
        .I3(v_cnt_reg[2]),
        .I4(v_cnt_reg[4]),
        .I5(v_cnt_reg[9]),
        .O(p_0_in__0[4]));
  LUT6 #(
    .INIT(64'h00000000A6AAAAAA)) 
    \v_cnt[5]_i_1 
       (.I0(v_cnt_reg[5]),
        .I1(v_cnt_reg[4]),
        .I2(\v_cnt[5]_i_2_n_0 ),
        .I3(v_cnt_reg[3]),
        .I4(v_cnt_reg[2]),
        .I5(v_cnt_reg[9]),
        .O(p_0_in__0[5]));
  LUT2 #(
    .INIT(4'h7)) 
    \v_cnt[5]_i_2 
       (.I0(\v_cnt_reg_n_0_[0] ),
        .I1(v_cnt_reg[1]),
        .O(\v_cnt[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h0000CC6C)) 
    \v_cnt[6]_i_1 
       (.I0(v_cnt_reg[5]),
        .I1(v_cnt_reg[6]),
        .I2(v_cnt_reg[4]),
        .I3(\v_cnt[7]_i_2_n_0 ),
        .I4(v_cnt_reg[9]),
        .O(p_0_in__0[6]));
  LUT6 #(
    .INIT(64'h00000000F0F078F0)) 
    \v_cnt[7]_i_1 
       (.I0(v_cnt_reg[5]),
        .I1(v_cnt_reg[6]),
        .I2(v_cnt_reg[7]),
        .I3(v_cnt_reg[4]),
        .I4(\v_cnt[7]_i_2_n_0 ),
        .I5(v_cnt_reg[9]),
        .O(p_0_in__0[7]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \v_cnt[7]_i_2 
       (.I0(v_cnt_reg[1]),
        .I1(\v_cnt_reg_n_0_[0] ),
        .I2(v_cnt_reg[3]),
        .I3(v_cnt_reg[2]),
        .O(\v_cnt[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FF007F80)) 
    \v_cnt[8]_i_1 
       (.I0(v_cnt_reg[6]),
        .I1(v_cnt_reg[5]),
        .I2(v_cnt_reg[7]),
        .I3(v_cnt_reg[8]),
        .I4(\v_cnt[8]_i_2_n_0 ),
        .I5(v_cnt_reg[9]),
        .O(p_0_in__0[8]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \v_cnt[8]_i_2 
       (.I0(v_cnt_reg[2]),
        .I1(v_cnt_reg[3]),
        .I2(\v_cnt_reg_n_0_[0] ),
        .I3(v_cnt_reg[1]),
        .I4(v_cnt_reg[4]),
        .O(\v_cnt[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFD000000000000)) 
    \v_cnt[9]_i_1 
       (.I0(\h_cnt[6]_i_2_n_0 ),
        .I1(frame_addr[5]),
        .I2(frame_addr[4]),
        .I3(logic_x[6]),
        .I4(logic_x[8]),
        .I5(logic_x[7]),
        .O(sel));
  LUT5 #(
    .INIT(32'h70FF7070)) 
    \v_cnt[9]_i_2 
       (.I0(v_cnt_reg[2]),
        .I1(v_cnt_reg[3]),
        .I2(\v_cnt[9]_i_3_n_0 ),
        .I3(\vsync_delay[0]_i_2_n_0 ),
        .I4(\v_cnt[9]_i_4_n_0 ),
        .O(p_0_in__0[9]));
  LUT6 #(
    .INIT(64'h0000000100000000)) 
    \v_cnt[9]_i_3 
       (.I0(v_cnt_reg[6]),
        .I1(v_cnt_reg[7]),
        .I2(v_cnt_reg[4]),
        .I3(v_cnt_reg[5]),
        .I4(v_cnt_reg[8]),
        .I5(v_cnt_reg[9]),
        .O(\v_cnt[9]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000080000000)) 
    \v_cnt[9]_i_4 
       (.I0(v_cnt_reg[4]),
        .I1(v_cnt_reg[1]),
        .I2(\v_cnt_reg_n_0_[0] ),
        .I3(v_cnt_reg[3]),
        .I4(v_cnt_reg[2]),
        .I5(v_cnt_reg[9]),
        .O(\v_cnt[9]_i_4_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \v_cnt_reg[0] 
       (.C(pix_clk),
        .CE(sel),
        .CLR(reset),
        .D(p_0_in__0[0]),
        .Q(\v_cnt_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \v_cnt_reg[1] 
       (.C(pix_clk),
        .CE(sel),
        .CLR(reset),
        .D(p_0_in__0[1]),
        .Q(v_cnt_reg[1]));
  FDCE #(
    .INIT(1'b0)) 
    \v_cnt_reg[2] 
       (.C(pix_clk),
        .CE(sel),
        .CLR(reset),
        .D(p_0_in__0[2]),
        .Q(v_cnt_reg[2]));
  FDCE #(
    .INIT(1'b0)) 
    \v_cnt_reg[3] 
       (.C(pix_clk),
        .CE(sel),
        .CLR(reset),
        .D(p_0_in__0[3]),
        .Q(v_cnt_reg[3]));
  FDCE #(
    .INIT(1'b0)) 
    \v_cnt_reg[4] 
       (.C(pix_clk),
        .CE(sel),
        .CLR(reset),
        .D(p_0_in__0[4]),
        .Q(v_cnt_reg[4]));
  FDCE #(
    .INIT(1'b0)) 
    \v_cnt_reg[5] 
       (.C(pix_clk),
        .CE(sel),
        .CLR(reset),
        .D(p_0_in__0[5]),
        .Q(v_cnt_reg[5]));
  FDCE #(
    .INIT(1'b0)) 
    \v_cnt_reg[6] 
       (.C(pix_clk),
        .CE(sel),
        .CLR(reset),
        .D(p_0_in__0[6]),
        .Q(v_cnt_reg[6]));
  FDCE #(
    .INIT(1'b0)) 
    \v_cnt_reg[7] 
       (.C(pix_clk),
        .CE(sel),
        .CLR(reset),
        .D(p_0_in__0[7]),
        .Q(v_cnt_reg[7]));
  FDCE #(
    .INIT(1'b0)) 
    \v_cnt_reg[8] 
       (.C(pix_clk),
        .CE(sel),
        .CLR(reset),
        .D(p_0_in__0[8]),
        .Q(v_cnt_reg[8]));
  FDCE #(
    .INIT(1'b0)) 
    \v_cnt_reg[9] 
       (.C(pix_clk),
        .CE(sel),
        .CLR(reset),
        .D(p_0_in__0[9]),
        .Q(v_cnt_reg[9]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \vga_rgb[0]_INST_0 
       (.I0(\video_on_delay_reg_n_0_[1] ),
        .I1(frame_pixel[0]),
        .O(vga_rgb[0]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \vga_rgb[10]_INST_0 
       (.I0(\video_on_delay_reg_n_0_[1] ),
        .I1(frame_pixel[10]),
        .O(vga_rgb[10]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \vga_rgb[11]_INST_0 
       (.I0(\video_on_delay_reg_n_0_[1] ),
        .I1(frame_pixel[11]),
        .O(vga_rgb[11]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \vga_rgb[1]_INST_0 
       (.I0(\video_on_delay_reg_n_0_[1] ),
        .I1(frame_pixel[1]),
        .O(vga_rgb[1]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \vga_rgb[2]_INST_0 
       (.I0(\video_on_delay_reg_n_0_[1] ),
        .I1(frame_pixel[2]),
        .O(vga_rgb[2]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \vga_rgb[3]_INST_0 
       (.I0(\video_on_delay_reg_n_0_[1] ),
        .I1(frame_pixel[3]),
        .O(vga_rgb[3]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \vga_rgb[4]_INST_0 
       (.I0(\video_on_delay_reg_n_0_[1] ),
        .I1(frame_pixel[4]),
        .O(vga_rgb[4]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \vga_rgb[5]_INST_0 
       (.I0(\video_on_delay_reg_n_0_[1] ),
        .I1(frame_pixel[5]),
        .O(vga_rgb[5]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \vga_rgb[6]_INST_0 
       (.I0(\video_on_delay_reg_n_0_[1] ),
        .I1(frame_pixel[6]),
        .O(vga_rgb[6]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \vga_rgb[7]_INST_0 
       (.I0(\video_on_delay_reg_n_0_[1] ),
        .I1(frame_pixel[7]),
        .O(vga_rgb[7]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \vga_rgb[8]_INST_0 
       (.I0(\video_on_delay_reg_n_0_[1] ),
        .I1(frame_pixel[8]),
        .O(vga_rgb[8]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \vga_rgb[9]_INST_0 
       (.I0(\video_on_delay_reg_n_0_[1] ),
        .I1(frame_pixel[9]),
        .O(vga_rgb[9]));
  LUT5 #(
    .INIT(32'h01550000)) 
    \video_on_delay[0]_i_1 
       (.I0(v_cnt_reg[9]),
        .I1(logic_x[7]),
        .I2(logic_x[6]),
        .I3(logic_x[8]),
        .I4(\vsync_delay[0]_i_2_n_0 ),
        .O(\video_on_delay[0]_i_1_n_0 ));
  FDRE \video_on_delay_reg[0] 
       (.C(pix_clk),
        .CE(1'b1),
        .D(\video_on_delay[0]_i_1_n_0 ),
        .Q(\video_on_delay_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \video_on_delay_reg[1] 
       (.C(pix_clk),
        .CE(1'b1),
        .D(\video_on_delay_reg_n_0_[0] ),
        .Q(\video_on_delay_reg_n_0_[1] ),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFEFFFFFF)) 
    \vsync_delay[0]_i_1 
       (.I0(v_cnt_reg[4]),
        .I1(v_cnt_reg[9]),
        .I2(v_cnt_reg[2]),
        .I3(v_cnt_reg[1]),
        .I4(v_cnt_reg[3]),
        .I5(\vsync_delay[0]_i_2_n_0 ),
        .O(\vsync_delay[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \vsync_delay[0]_i_2 
       (.I0(v_cnt_reg[7]),
        .I1(v_cnt_reg[5]),
        .I2(v_cnt_reg[6]),
        .I3(v_cnt_reg[8]),
        .O(\vsync_delay[0]_i_2_n_0 ));
  FDRE \vsync_delay_reg[0] 
       (.C(pix_clk),
        .CE(1'b1),
        .D(\vsync_delay[0]_i_1_n_0 ),
        .Q(vsync_delay),
        .R(1'b0));
  FDRE \vsync_delay_reg[1] 
       (.C(pix_clk),
        .CE(1'b1),
        .D(vsync_delay),
        .Q(vsync),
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
