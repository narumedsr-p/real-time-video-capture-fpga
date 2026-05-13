// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Tue May 12 13:27:47 2026
// Host        : LAPTOP-L8V7HB55 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/Chula/hwsyn/Project_fin/Real-Time-Video-Capture-FPGA/real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ip/ov7670_top_ov7670_capture_0_0/ov7670_top_ov7670_capture_0_0_sim_netlist.v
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
   (clk,
    pclk,
    vsync,
    href,
    d,
    addr,
    dout,
    we);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input clk;
  input pclk;
  input vsync;
  input href;
  input [7:0]d;
  output [16:0]addr;
  output [11:0]dout;
  output we;

  wire [16:0]addr;
  wire clk;
  wire [7:0]d;
  wire [11:0]dout;
  wire href;
  wire pclk;
  wire vsync;
  wire we;

  ov7670_top_ov7670_capture_0_0_ov7670_capture inst
       (.addr({addr[16:6],addr[4:0]}),
        .addr__1_0(addr[5]),
        .clk(clk),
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
    addr__1_0,
    addr,
    we,
    vsync,
    clk,
    href,
    pclk,
    d);
  output [11:0]dout;
  output addr__1_0;
  output [15:0]addr;
  output we;
  input vsync;
  input clk;
  input href;
  input pclk;
  input [7:0]d;

  wire [8:0]A;
  wire [8:0]C;
  wire [15:0]addr;
  wire [16:7]addr0;
  wire \addr[10]_INST_0_i_1_n_0 ;
  wire \addr[10]_INST_0_i_1_n_1 ;
  wire \addr[10]_INST_0_i_1_n_2 ;
  wire \addr[10]_INST_0_i_1_n_3 ;
  wire \addr[10]_INST_0_i_2_n_0 ;
  wire \addr[10]_INST_0_i_3_n_0 ;
  wire \addr[10]_INST_0_i_4_n_0 ;
  wire \addr[10]_INST_0_n_0 ;
  wire \addr[10]_INST_0_n_1 ;
  wire \addr[10]_INST_0_n_2 ;
  wire \addr[10]_INST_0_n_3 ;
  wire \addr[14]_INST_0_i_1_n_3 ;
  wire \addr[14]_INST_0_i_2_n_0 ;
  wire \addr[14]_INST_0_i_2_n_1 ;
  wire \addr[14]_INST_0_i_2_n_2 ;
  wire \addr[14]_INST_0_i_2_n_3 ;
  wire \addr[14]_INST_0_i_3_n_0 ;
  wire \addr[14]_INST_0_i_4_n_0 ;
  wire \addr[14]_INST_0_i_5_n_0 ;
  wire \addr[14]_INST_0_i_6_n_0 ;
  wire \addr[14]_INST_0_n_2 ;
  wire \addr[14]_INST_0_n_3 ;
  wire \addr[6]_INST_0_i_1_n_0 ;
  wire \addr[6]_INST_0_i_2_n_0 ;
  wire \addr[6]_INST_0_i_3_n_0 ;
  wire \addr[6]_INST_0_n_0 ;
  wire \addr[6]_INST_0_n_1 ;
  wire \addr[6]_INST_0_n_2 ;
  wire \addr[6]_INST_0_n_3 ;
  wire addr__0_n_0;
  wire addr__12_n_0;
  wire addr__13_n_0;
  wire addr__14_n_0;
  wire addr__15_n_0;
  wire addr__16_n_0;
  wire addr__1_0;
  wire addr__1_i_1_n_0;
  wire addr__1_i_4_n_0;
  wire addr__2_i_2_n_0;
  wire addr__3_i_2_n_0;
  wire addr__7_n_0;
  wire byte_phase_i_1_n_0;
  wire byte_phase_reg_n_0;
  wire clk;
  wire [7:0]d;
  wire [7:0]d_latch;
  wire [0:0]d_latch_0;
  wire [7:0]d_r1;
  wire [7:0]d_r2;
  wire [11:0]dout;
  wire \dout[11]_i_1_n_0 ;
  wire \dout[11]_i_2_n_0 ;
  wire \dout[11]_i_3_n_0 ;
  wire href;
  wire href_r1;
  wire href_r2;
  wire old_href;
  wire old_href_i_1_n_0;
  wire [0:0]p_0_in;
  wire pclk;
  wire pclk_r1;
  wire pclk_r2;
  wire vsync;
  wire vsync_r1;
  wire vsync_r2;
  wire we;
  wire [0:0]x_cnt;
  wire \x_cnt[0]_i_1_n_0 ;
  wire \x_cnt_reg_n_0_[0] ;
  wire y_cnt;
  wire \y_cnt[6]_i_2_n_0 ;
  wire [9:0]y_cnt_reg;
  wire [3:2]\NLW_addr[14]_INST_0_CO_UNCONNECTED ;
  wire [3:3]\NLW_addr[14]_INST_0_O_UNCONNECTED ;
  wire [3:1]\NLW_addr[14]_INST_0_i_1_CO_UNCONNECTED ;
  wire [3:2]\NLW_addr[14]_INST_0_i_1_O_UNCONNECTED ;

  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \addr[10]_INST_0 
       (.CI(\addr[6]_INST_0_n_0 ),
        .CO({\addr[10]_INST_0_n_0 ,\addr[10]_INST_0_n_1 ,\addr[10]_INST_0_n_2 ,\addr[10]_INST_0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(addr[12:9]),
        .S(addr0[13:10]));
  CARRY4 \addr[10]_INST_0_i_1 
       (.CI(1'b0),
        .CO({\addr[10]_INST_0_i_1_n_0 ,\addr[10]_INST_0_i_1_n_1 ,\addr[10]_INST_0_i_1_n_2 ,\addr[10]_INST_0_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({y_cnt_reg[5],addr__12_n_0,addr__13_n_0,1'b0}),
        .O(addr0[10:7]),
        .S({\addr[10]_INST_0_i_2_n_0 ,\addr[10]_INST_0_i_3_n_0 ,\addr[10]_INST_0_i_4_n_0 ,addr__14_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    \addr[10]_INST_0_i_2 
       (.I0(y_cnt_reg[5]),
        .I1(addr__13_n_0),
        .O(\addr[10]_INST_0_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \addr[10]_INST_0_i_3 
       (.I0(addr__12_n_0),
        .I1(addr__14_n_0),
        .O(\addr[10]_INST_0_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \addr[10]_INST_0_i_4 
       (.I0(addr__13_n_0),
        .I1(addr__15_n_0),
        .O(\addr[10]_INST_0_i_4_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \addr[14]_INST_0 
       (.CI(\addr[10]_INST_0_n_0 ),
        .CO({\NLW_addr[14]_INST_0_CO_UNCONNECTED [3:2],\addr[14]_INST_0_n_2 ,\addr[14]_INST_0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_addr[14]_INST_0_O_UNCONNECTED [3],addr[15:13]}),
        .S({1'b0,addr0[16:14]}));
  CARRY4 \addr[14]_INST_0_i_1 
       (.CI(\addr[14]_INST_0_i_2_n_0 ),
        .CO({\NLW_addr[14]_INST_0_i_1_CO_UNCONNECTED [3:1],\addr[14]_INST_0_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_addr[14]_INST_0_i_1_O_UNCONNECTED [3:2],addr0[16:15]}),
        .S({1'b0,1'b0,y_cnt_reg[9:8]}));
  CARRY4 \addr[14]_INST_0_i_2 
       (.CI(\addr[10]_INST_0_i_1_n_0 ),
        .CO({\addr[14]_INST_0_i_2_n_0 ,\addr[14]_INST_0_i_2_n_1 ,\addr[14]_INST_0_i_2_n_2 ,\addr[14]_INST_0_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI(y_cnt_reg[9:6]),
        .O(addr0[14:11]),
        .S({\addr[14]_INST_0_i_3_n_0 ,\addr[14]_INST_0_i_4_n_0 ,\addr[14]_INST_0_i_5_n_0 ,\addr[14]_INST_0_i_6_n_0 }));
  LUT2 #(
    .INIT(4'h6)) 
    \addr[14]_INST_0_i_3 
       (.I0(y_cnt_reg[9]),
        .I1(y_cnt_reg[7]),
        .O(\addr[14]_INST_0_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \addr[14]_INST_0_i_4 
       (.I0(y_cnt_reg[8]),
        .I1(y_cnt_reg[6]),
        .O(\addr[14]_INST_0_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \addr[14]_INST_0_i_5 
       (.I0(y_cnt_reg[7]),
        .I1(y_cnt_reg[5]),
        .O(\addr[14]_INST_0_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \addr[14]_INST_0_i_6 
       (.I0(y_cnt_reg[6]),
        .I1(addr__12_n_0),
        .O(\addr[14]_INST_0_i_6_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \addr[6]_INST_0 
       (.CI(1'b0),
        .CO({\addr[6]_INST_0_n_0 ,\addr[6]_INST_0_n_1 ,\addr[6]_INST_0_n_2 ,\addr[6]_INST_0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,addr0[8:7],addr__15_n_0}),
        .O(addr[8:5]),
        .S({addr0[9],\addr[6]_INST_0_i_1_n_0 ,\addr[6]_INST_0_i_2_n_0 ,\addr[6]_INST_0_i_3_n_0 }));
  LUT2 #(
    .INIT(4'h6)) 
    \addr[6]_INST_0_i_1 
       (.I0(addr0[8]),
        .I1(addr__7_n_0),
        .O(\addr[6]_INST_0_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \addr[6]_INST_0_i_2 
       (.I0(addr0[7]),
        .I1(addr__16_n_0),
        .O(\addr[6]_INST_0_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \addr[6]_INST_0_i_3 
       (.I0(addr__15_n_0),
        .I1(addr__0_n_0),
        .O(\addr[6]_INST_0_i_3_n_0 ));
  FDRE addr__0
       (.C(clk),
        .CE(x_cnt),
        .D(C[6]),
        .Q(addr__0_n_0),
        .R(addr__1_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hD020)) 
    addr__0_i_1
       (.I0(addr__1_0),
        .I1(addr__1_i_4_n_0),
        .I2(byte_phase_reg_n_0),
        .I3(addr__0_n_0),
        .O(C[6]));
  FDRE addr__1
       (.C(clk),
        .CE(x_cnt),
        .D(C[5]),
        .Q(addr__1_0),
        .R(addr__1_i_1_n_0));
  FDRE addr__12
       (.C(clk),
        .CE(y_cnt),
        .D(A[3]),
        .Q(addr__12_n_0),
        .R(addr__1_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    addr__12_i_1
       (.I0(addr__14_n_0),
        .I1(y_cnt_reg[0]),
        .I2(addr__15_n_0),
        .I3(addr__13_n_0),
        .I4(addr__12_n_0),
        .O(A[3]));
  FDRE addr__13
       (.C(clk),
        .CE(y_cnt),
        .D(A[2]),
        .Q(addr__13_n_0),
        .R(addr__1_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    addr__13_i_1
       (.I0(addr__15_n_0),
        .I1(y_cnt_reg[0]),
        .I2(addr__14_n_0),
        .I3(addr__13_n_0),
        .O(A[2]));
  FDRE addr__14
       (.C(clk),
        .CE(y_cnt),
        .D(A[1]),
        .Q(addr__14_n_0),
        .R(addr__1_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h78)) 
    addr__14_i_1
       (.I0(y_cnt_reg[0]),
        .I1(addr__15_n_0),
        .I2(addr__14_n_0),
        .O(A[1]));
  FDRE addr__15
       (.C(clk),
        .CE(y_cnt),
        .D(A[0]),
        .Q(addr__15_n_0),
        .R(addr__1_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    addr__15_i_1
       (.I0(y_cnt_reg[0]),
        .I1(addr__15_n_0),
        .O(A[0]));
  FDRE addr__16
       (.C(clk),
        .CE(x_cnt),
        .D(C[7]),
        .Q(addr__16_n_0),
        .R(addr__1_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hDF002000)) 
    addr__16_i_1
       (.I0(addr__0_n_0),
        .I1(addr__1_i_4_n_0),
        .I2(addr__1_0),
        .I3(byte_phase_reg_n_0),
        .I4(addr__16_n_0),
        .O(C[7]));
  LUT3 #(
    .INIT(8'h20)) 
    addr__1_i_1
       (.I0(pclk_r1),
        .I1(pclk_r2),
        .I2(vsync_r2),
        .O(addr__1_i_1_n_0));
  LUT5 #(
    .INIT(32'h08000C00)) 
    addr__1_i_2
       (.I0(byte_phase_reg_n_0),
        .I1(pclk_r1),
        .I2(pclk_r2),
        .I3(href_r2),
        .I4(old_href),
        .O(x_cnt));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h84)) 
    addr__1_i_3
       (.I0(addr__1_i_4_n_0),
        .I1(byte_phase_reg_n_0),
        .I2(addr__1_0),
        .O(C[5]));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    addr__1_i_4
       (.I0(addr[4]),
        .I1(addr[2]),
        .I2(addr[0]),
        .I3(\x_cnt_reg_n_0_[0] ),
        .I4(addr[1]),
        .I5(addr[3]),
        .O(addr__1_i_4_n_0));
  FDRE addr__2
       (.C(clk),
        .CE(x_cnt),
        .D(C[4]),
        .Q(addr[4]),
        .R(addr__1_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h48)) 
    addr__2_i_1
       (.I0(addr__2_i_2_n_0),
        .I1(byte_phase_reg_n_0),
        .I2(addr[4]),
        .O(C[4]));
  LUT5 #(
    .INIT(32'h80000000)) 
    addr__2_i_2
       (.I0(addr[3]),
        .I1(addr[1]),
        .I2(\x_cnt_reg_n_0_[0] ),
        .I3(addr[0]),
        .I4(addr[2]),
        .O(addr__2_i_2_n_0));
  FDRE addr__3
       (.C(clk),
        .CE(x_cnt),
        .D(C[3]),
        .Q(addr[3]),
        .R(addr__1_i_1_n_0));
  LUT6 #(
    .INIT(64'h7FFF000080000000)) 
    addr__3_i_1
       (.I0(addr[2]),
        .I1(addr[0]),
        .I2(\x_cnt_reg_n_0_[0] ),
        .I3(addr[1]),
        .I4(addr__3_i_2_n_0),
        .I5(addr[3]),
        .O(C[3]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h8)) 
    addr__3_i_2
       (.I0(byte_phase_reg_n_0),
        .I1(href_r2),
        .O(addr__3_i_2_n_0));
  FDRE addr__4
       (.C(clk),
        .CE(x_cnt),
        .D(C[2]),
        .Q(addr[2]),
        .R(addr__1_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h7F008000)) 
    addr__4_i_1
       (.I0(addr[1]),
        .I1(\x_cnt_reg_n_0_[0] ),
        .I2(addr[0]),
        .I3(byte_phase_reg_n_0),
        .I4(addr[2]),
        .O(C[2]));
  FDRE addr__5
       (.C(clk),
        .CE(x_cnt),
        .D(C[1]),
        .Q(addr[1]),
        .R(addr__1_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h7080)) 
    addr__5_i_1
       (.I0(addr[0]),
        .I1(\x_cnt_reg_n_0_[0] ),
        .I2(byte_phase_reg_n_0),
        .I3(addr[1]),
        .O(C[1]));
  FDRE addr__6
       (.C(clk),
        .CE(x_cnt),
        .D(C[0]),
        .Q(addr[0]),
        .R(addr__1_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h28)) 
    addr__6_i_1
       (.I0(byte_phase_reg_n_0),
        .I1(\x_cnt_reg_n_0_[0] ),
        .I2(addr[0]),
        .O(C[0]));
  FDRE addr__7
       (.C(clk),
        .CE(x_cnt),
        .D(C[8]),
        .Q(addr__7_n_0),
        .R(addr__1_i_1_n_0));
  LUT6 #(
    .INIT(64'hDFFF000020000000)) 
    addr_i_1
       (.I0(addr__1_0),
        .I1(addr__1_i_4_n_0),
        .I2(addr__0_n_0),
        .I3(addr__16_n_0),
        .I4(addr__3_i_2_n_0),
        .I5(addr__7_n_0),
        .O(C[8]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hC1CCC4CC)) 
    byte_phase_i_1
       (.I0(vsync_r2),
        .I1(byte_phase_reg_n_0),
        .I2(pclk_r2),
        .I3(pclk_r1),
        .I4(href_r2),
        .O(byte_phase_i_1_n_0));
  FDRE byte_phase_reg
       (.C(clk),
        .CE(1'b1),
        .D(byte_phase_i_1_n_0),
        .Q(byte_phase_reg_n_0),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h00040000)) 
    \d_latch[7]_i_1 
       (.I0(byte_phase_reg_n_0),
        .I1(href_r2),
        .I2(vsync_r2),
        .I3(pclk_r2),
        .I4(pclk_r1),
        .O(d_latch_0));
  FDRE \d_latch_reg[0] 
       (.C(clk),
        .CE(d_latch_0),
        .D(d_r2[0]),
        .Q(d_latch[0]),
        .R(1'b0));
  FDRE \d_latch_reg[1] 
       (.C(clk),
        .CE(d_latch_0),
        .D(d_r2[1]),
        .Q(d_latch[1]),
        .R(1'b0));
  FDRE \d_latch_reg[2] 
       (.C(clk),
        .CE(d_latch_0),
        .D(d_r2[2]),
        .Q(d_latch[2]),
        .R(1'b0));
  FDRE \d_latch_reg[4] 
       (.C(clk),
        .CE(d_latch_0),
        .D(d_r2[4]),
        .Q(d_latch[4]),
        .R(1'b0));
  FDRE \d_latch_reg[5] 
       (.C(clk),
        .CE(d_latch_0),
        .D(d_r2[5]),
        .Q(d_latch[5]),
        .R(1'b0));
  FDRE \d_latch_reg[6] 
       (.C(clk),
        .CE(d_latch_0),
        .D(d_r2[6]),
        .Q(d_latch[6]),
        .R(1'b0));
  FDRE \d_latch_reg[7] 
       (.C(clk),
        .CE(d_latch_0),
        .D(d_r2[7]),
        .Q(d_latch[7]),
        .R(1'b0));
  FDRE \d_r1_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(d[0]),
        .Q(d_r1[0]),
        .R(1'b0));
  FDRE \d_r1_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(d[1]),
        .Q(d_r1[1]),
        .R(1'b0));
  FDRE \d_r1_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(d[2]),
        .Q(d_r1[2]),
        .R(1'b0));
  FDRE \d_r1_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(d[3]),
        .Q(d_r1[3]),
        .R(1'b0));
  FDRE \d_r1_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(d[4]),
        .Q(d_r1[4]),
        .R(1'b0));
  FDRE \d_r1_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(d[5]),
        .Q(d_r1[5]),
        .R(1'b0));
  FDRE \d_r1_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(d[6]),
        .Q(d_r1[6]),
        .R(1'b0));
  FDRE \d_r1_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(d[7]),
        .Q(d_r1[7]),
        .R(1'b0));
  FDRE \d_r2_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(d_r1[0]),
        .Q(d_r2[0]),
        .R(1'b0));
  FDRE \d_r2_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(d_r1[1]),
        .Q(d_r2[1]),
        .R(1'b0));
  FDRE \d_r2_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(d_r1[2]),
        .Q(d_r2[2]),
        .R(1'b0));
  FDRE \d_r2_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(d_r1[3]),
        .Q(d_r2[3]),
        .R(1'b0));
  FDRE \d_r2_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(d_r1[4]),
        .Q(d_r2[4]),
        .R(1'b0));
  FDRE \d_r2_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(d_r1[5]),
        .Q(d_r2[5]),
        .R(1'b0));
  FDRE \d_r2_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(d_r1[6]),
        .Q(d_r2[6]),
        .R(1'b0));
  FDRE \d_r2_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(d_r1[7]),
        .Q(d_r2[7]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0000000002020222)) 
    \dout[11]_i_1 
       (.I0(\dout[11]_i_2_n_0 ),
        .I1(\dout[11]_i_3_n_0 ),
        .I2(addr__7_n_0),
        .I3(addr__16_n_0),
        .I4(addr__0_n_0),
        .I5(y_cnt_reg[0]),
        .O(\dout[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h04000000)) 
    \dout[11]_i_2 
       (.I0(vsync_r2),
        .I1(pclk_r1),
        .I2(pclk_r2),
        .I3(href_r2),
        .I4(byte_phase_reg_n_0),
        .O(\dout[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFEEEEEEEEEEEEEEE)) 
    \dout[11]_i_3 
       (.I0(y_cnt_reg[9]),
        .I1(\x_cnt_reg_n_0_[0] ),
        .I2(y_cnt_reg[7]),
        .I3(y_cnt_reg[8]),
        .I4(y_cnt_reg[5]),
        .I5(y_cnt_reg[6]),
        .O(\dout[11]_i_3_n_0 ));
  FDRE \dout_reg[0] 
       (.C(clk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d_r2[1]),
        .Q(dout[0]),
        .R(1'b0));
  FDRE \dout_reg[10] 
       (.C(clk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d_latch[6]),
        .Q(dout[10]),
        .R(1'b0));
  FDRE \dout_reg[11] 
       (.C(clk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d_latch[7]),
        .Q(dout[11]),
        .R(1'b0));
  FDRE \dout_reg[1] 
       (.C(clk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d_r2[2]),
        .Q(dout[1]),
        .R(1'b0));
  FDRE \dout_reg[2] 
       (.C(clk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d_r2[3]),
        .Q(dout[2]),
        .R(1'b0));
  FDRE \dout_reg[3] 
       (.C(clk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d_r2[4]),
        .Q(dout[3]),
        .R(1'b0));
  FDRE \dout_reg[4] 
       (.C(clk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d_r2[7]),
        .Q(dout[4]),
        .R(1'b0));
  FDRE \dout_reg[5] 
       (.C(clk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d_latch[0]),
        .Q(dout[5]),
        .R(1'b0));
  FDRE \dout_reg[6] 
       (.C(clk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d_latch[1]),
        .Q(dout[6]),
        .R(1'b0));
  FDRE \dout_reg[7] 
       (.C(clk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d_latch[2]),
        .Q(dout[7]),
        .R(1'b0));
  FDRE \dout_reg[8] 
       (.C(clk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d_latch[4]),
        .Q(dout[8]),
        .R(1'b0));
  FDRE \dout_reg[9] 
       (.C(clk),
        .CE(\dout[11]_i_1_n_0 ),
        .D(d_latch[5]),
        .Q(dout[9]),
        .R(1'b0));
  FDRE href_r1_reg
       (.C(clk),
        .CE(1'b1),
        .D(href),
        .Q(href_r1),
        .R(1'b0));
  FDRE href_r2_reg
       (.C(clk),
        .CE(1'b1),
        .D(href_r1),
        .Q(href_r2),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hFB08)) 
    old_href_i_1
       (.I0(href_r2),
        .I1(pclk_r1),
        .I2(pclk_r2),
        .I3(old_href),
        .O(old_href_i_1_n_0));
  FDRE old_href_reg
       (.C(clk),
        .CE(1'b1),
        .D(old_href_i_1_n_0),
        .Q(old_href),
        .R(1'b0));
  FDRE pclk_r1_reg
       (.C(clk),
        .CE(1'b1),
        .D(pclk),
        .Q(pclk_r1),
        .R(1'b0));
  FDRE pclk_r2_reg
       (.C(clk),
        .CE(1'b1),
        .D(pclk_r1),
        .Q(pclk_r2),
        .R(1'b0));
  FDRE vsync_r1_reg
       (.C(clk),
        .CE(1'b1),
        .D(vsync),
        .Q(vsync_r1),
        .R(1'b0));
  FDRE vsync_r2_reg
       (.C(clk),
        .CE(1'b1),
        .D(vsync_r1),
        .Q(vsync_r2),
        .R(1'b0));
  FDRE we_reg
       (.C(clk),
        .CE(1'b1),
        .D(\dout[11]_i_1_n_0 ),
        .Q(we),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \x_cnt[0]_i_1 
       (.I0(byte_phase_reg_n_0),
        .I1(\x_cnt_reg_n_0_[0] ),
        .O(\x_cnt[0]_i_1_n_0 ));
  FDRE \x_cnt_reg[0] 
       (.C(clk),
        .CE(x_cnt),
        .D(\x_cnt[0]_i_1_n_0 ),
        .Q(\x_cnt_reg_n_0_[0] ),
        .R(addr__1_i_1_n_0));
  LUT4 #(
    .INIT(16'h0400)) 
    \y_cnt[0]_i_1 
       (.I0(href_r2),
        .I1(old_href),
        .I2(pclk_r2),
        .I3(pclk_r1),
        .O(y_cnt));
  LUT1 #(
    .INIT(2'h1)) 
    \y_cnt[0]_i_2 
       (.I0(y_cnt_reg[0]),
        .O(p_0_in));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \y_cnt[5]_i_1 
       (.I0(addr__13_n_0),
        .I1(addr__15_n_0),
        .I2(y_cnt_reg[0]),
        .I3(addr__14_n_0),
        .I4(addr__12_n_0),
        .I5(y_cnt_reg[5]),
        .O(A[4]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h9)) 
    \y_cnt[6]_i_1 
       (.I0(\y_cnt[6]_i_2_n_0 ),
        .I1(y_cnt_reg[6]),
        .O(A[5]));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \y_cnt[6]_i_2 
       (.I0(y_cnt_reg[5]),
        .I1(addr__13_n_0),
        .I2(addr__15_n_0),
        .I3(y_cnt_reg[0]),
        .I4(addr__14_n_0),
        .I5(addr__12_n_0),
        .O(\y_cnt[6]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB4)) 
    \y_cnt[7]_i_1 
       (.I0(\y_cnt[6]_i_2_n_0 ),
        .I1(y_cnt_reg[6]),
        .I2(y_cnt_reg[7]),
        .O(A[6]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hDF20)) 
    \y_cnt[8]_i_1 
       (.I0(y_cnt_reg[6]),
        .I1(\y_cnt[6]_i_2_n_0 ),
        .I2(y_cnt_reg[7]),
        .I3(y_cnt_reg[8]),
        .O(A[7]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hF7FF0800)) 
    \y_cnt[9]_i_1 
       (.I0(y_cnt_reg[8]),
        .I1(y_cnt_reg[7]),
        .I2(\y_cnt[6]_i_2_n_0 ),
        .I3(y_cnt_reg[6]),
        .I4(y_cnt_reg[9]),
        .O(A[8]));
  FDRE \y_cnt_reg[0] 
       (.C(clk),
        .CE(y_cnt),
        .D(p_0_in),
        .Q(y_cnt_reg[0]),
        .R(addr__1_i_1_n_0));
  FDRE \y_cnt_reg[5] 
       (.C(clk),
        .CE(y_cnt),
        .D(A[4]),
        .Q(y_cnt_reg[5]),
        .R(addr__1_i_1_n_0));
  FDRE \y_cnt_reg[6] 
       (.C(clk),
        .CE(y_cnt),
        .D(A[5]),
        .Q(y_cnt_reg[6]),
        .R(addr__1_i_1_n_0));
  FDRE \y_cnt_reg[7] 
       (.C(clk),
        .CE(y_cnt),
        .D(A[6]),
        .Q(y_cnt_reg[7]),
        .R(addr__1_i_1_n_0));
  FDRE \y_cnt_reg[8] 
       (.C(clk),
        .CE(y_cnt),
        .D(A[7]),
        .Q(y_cnt_reg[8]),
        .R(addr__1_i_1_n_0));
  FDRE \y_cnt_reg[9] 
       (.C(clk),
        .CE(y_cnt),
        .D(A[8]),
        .Q(y_cnt_reg[9]),
        .R(addr__1_i_1_n_0));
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
