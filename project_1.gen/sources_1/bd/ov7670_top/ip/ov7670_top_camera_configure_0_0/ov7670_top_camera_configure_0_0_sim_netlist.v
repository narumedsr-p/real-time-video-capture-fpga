// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Thu Apr  9 22:51:53 2026
// Host        : iHC-ITUHQ5107 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/usEr/Desktop/project_1/project_1.gen/sources_1/bd/ov7670_top/ip/ov7670_top_camera_configure_0_0/ov7670_top_camera_configure_0_0_sim_netlist.v
// Design      : ov7670_top_camera_configure_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "ov7670_top_camera_configure_0_0,camera_configure,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "camera_configure,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module ov7670_top_camera_configure_0_0
   (clk,
    reset,
    sioc,
    siod,
    done);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input reset;
  output sioc;
  inout siod;
  output done;

  wire clk;
  wire done;
  wire reset;
  wire sioc;
  wire siod;

  ov7670_top_camera_configure_0_0_camera_configure inst
       (.clk(clk),
        .done(done),
        .reset(reset),
        .sioc(sioc),
        .siod(siod));
endmodule

(* ORIG_REF_NAME = "OV7670_config" *) 
module ov7670_top_camera_configure_0_0_OV7670_config
   (FSM_state,
    done,
    SCCB_start,
    \rom_addr_reg[2]_0 ,
    \rom_addr_reg[3]_0 ,
    \rom_addr_reg[3]_1 ,
    \rom_addr_reg[1]_0 ,
    \rom_addr_reg[3]_2 ,
    \rom_addr_reg[3]_3 ,
    \rom_addr_reg[3]_4 ,
    \rom_addr_reg[0]_0 ,
    \rom_addr_reg[0]_1 ,
    \rom_addr_reg[3]_5 ,
    \rom_addr_reg[2]_1 ,
    \rom_addr_reg[3]_6 ,
    \rom_addr_reg[2]_2 ,
    \rom_addr_reg[0]_2 ,
    \rom_addr_reg[0]_3 ,
    \rom_addr_reg[3]_7 ,
    \FSM_state_reg[0]_0 ,
    \rom_addr_reg[5]_0 ,
    Q,
    \SCCB_interface_data_reg[7]_0 ,
    clk,
    \FSM_state_reg[0]_1 ,
    \timer_reg[0]_0 ,
    \timer_reg[31]_0 ,
    SCCB_ready,
    \FSM_state_reg[1]_0 ,
    E,
    reset,
    \rom_addr_reg[0]_4 ,
    \timer_reg[31]_1 ,
    \timer_reg[0]_1 ,
    \timer_reg[6]_0 ,
    \timer_reg[6]_1 ,
    rom_dout);
  output [1:0]FSM_state;
  output done;
  output SCCB_start;
  output \rom_addr_reg[2]_0 ;
  output \rom_addr_reg[3]_0 ;
  output \rom_addr_reg[3]_1 ;
  output \rom_addr_reg[1]_0 ;
  output \rom_addr_reg[3]_2 ;
  output \rom_addr_reg[3]_3 ;
  output \rom_addr_reg[3]_4 ;
  output \rom_addr_reg[0]_0 ;
  output \rom_addr_reg[0]_1 ;
  output \rom_addr_reg[3]_5 ;
  output \rom_addr_reg[2]_1 ;
  output \rom_addr_reg[3]_6 ;
  output \rom_addr_reg[2]_2 ;
  output \rom_addr_reg[0]_2 ;
  output \rom_addr_reg[0]_3 ;
  output \rom_addr_reg[3]_7 ;
  output \FSM_state_reg[0]_0 ;
  output \rom_addr_reg[5]_0 ;
  output [7:0]Q;
  output [7:0]\SCCB_interface_data_reg[7]_0 ;
  input clk;
  input \FSM_state_reg[0]_1 ;
  input \timer_reg[0]_0 ;
  input \timer_reg[31]_0 ;
  input SCCB_ready;
  input \FSM_state_reg[1]_0 ;
  input [0:0]E;
  input reset;
  input \rom_addr_reg[0]_4 ;
  input \timer_reg[31]_1 ;
  input \timer_reg[0]_1 ;
  input \timer_reg[6]_0 ;
  input \timer_reg[6]_1 ;
  input [15:0]rom_dout;

  wire [0:0]E;
  wire [1:0]FSM_state;
  wire \FSM_state[1]_i_10_n_0 ;
  wire \FSM_state[1]_i_11_n_0 ;
  wire \FSM_state[1]_i_1_n_0 ;
  wire \FSM_state[1]_i_2__0_n_0 ;
  wire \FSM_state[1]_i_4_n_0 ;
  wire \FSM_state[1]_i_5_n_0 ;
  wire \FSM_state[1]_i_6_n_0 ;
  wire \FSM_state[1]_i_7_n_0 ;
  wire \FSM_state[1]_i_8_n_0 ;
  wire \FSM_state[1]_i_9_n_0 ;
  wire \FSM_state_reg[0]_0 ;
  wire \FSM_state_reg[0]_1 ;
  wire \FSM_state_reg[1]_0 ;
  wire [7:0]Q;
  wire [7:0]\SCCB_interface_data_reg[7]_0 ;
  wire SCCB_interface_start_i_1_n_0;
  wire SCCB_ready;
  wire SCCB_start;
  wire clk;
  wire [31:1]data0;
  wire done;
  wire done_i_1_n_0;
  wire [7:1]p_0_in;
  wire reset;
  wire [7:0]rom_addr;
  wire \rom_addr[0]_i_1_n_0 ;
  wire \rom_addr[7]_i_1_n_0 ;
  wire \rom_addr[7]_i_2_n_0 ;
  wire \rom_addr[7]_i_5_n_0 ;
  wire \rom_addr[7]_i_6_n_0 ;
  wire \rom_addr_reg[0]_0 ;
  wire \rom_addr_reg[0]_1 ;
  wire \rom_addr_reg[0]_2 ;
  wire \rom_addr_reg[0]_3 ;
  wire \rom_addr_reg[0]_4 ;
  wire \rom_addr_reg[1]_0 ;
  wire \rom_addr_reg[2]_0 ;
  wire \rom_addr_reg[2]_1 ;
  wire \rom_addr_reg[2]_2 ;
  wire \rom_addr_reg[3]_0 ;
  wire \rom_addr_reg[3]_1 ;
  wire \rom_addr_reg[3]_2 ;
  wire \rom_addr_reg[3]_3 ;
  wire \rom_addr_reg[3]_4 ;
  wire \rom_addr_reg[3]_5 ;
  wire \rom_addr_reg[3]_6 ;
  wire \rom_addr_reg[3]_7 ;
  wire \rom_addr_reg[5]_0 ;
  wire [15:0]rom_dout;
  wire [31:0]timer;
  wire timer1_carry__0_i_1__0_n_0;
  wire timer1_carry__0_i_2__0_n_0;
  wire timer1_carry__0_i_3__0_n_0;
  wire timer1_carry__0_i_4__0_n_0;
  wire timer1_carry__0_n_0;
  wire timer1_carry__0_n_1;
  wire timer1_carry__0_n_2;
  wire timer1_carry__0_n_3;
  wire timer1_carry__1_i_1__0_n_0;
  wire timer1_carry__1_i_2__0_n_0;
  wire timer1_carry__1_i_3__0_n_0;
  wire timer1_carry__1_i_4__0_n_0;
  wire timer1_carry__1_n_0;
  wire timer1_carry__1_n_1;
  wire timer1_carry__1_n_2;
  wire timer1_carry__1_n_3;
  wire timer1_carry__2_i_1__0_n_0;
  wire timer1_carry__2_i_2__0_n_0;
  wire timer1_carry__2_i_3__0_n_0;
  wire timer1_carry__2_i_4__0_n_0;
  wire timer1_carry__2_n_0;
  wire timer1_carry__2_n_1;
  wire timer1_carry__2_n_2;
  wire timer1_carry__2_n_3;
  wire timer1_carry__3_i_1__0_n_0;
  wire timer1_carry__3_i_2__0_n_0;
  wire timer1_carry__3_i_3__0_n_0;
  wire timer1_carry__3_i_4__0_n_0;
  wire timer1_carry__3_n_0;
  wire timer1_carry__3_n_1;
  wire timer1_carry__3_n_2;
  wire timer1_carry__3_n_3;
  wire timer1_carry__4_i_1__0_n_0;
  wire timer1_carry__4_i_2__0_n_0;
  wire timer1_carry__4_i_3__0_n_0;
  wire timer1_carry__4_i_4__0_n_0;
  wire timer1_carry__4_n_0;
  wire timer1_carry__4_n_1;
  wire timer1_carry__4_n_2;
  wire timer1_carry__4_n_3;
  wire timer1_carry__5_i_1__0_n_0;
  wire timer1_carry__5_i_2__0_n_0;
  wire timer1_carry__5_i_3__0_n_0;
  wire timer1_carry__5_i_4__0_n_0;
  wire timer1_carry__5_n_0;
  wire timer1_carry__5_n_1;
  wire timer1_carry__5_n_2;
  wire timer1_carry__5_n_3;
  wire timer1_carry__6_i_1__0_n_0;
  wire timer1_carry__6_i_2__0_n_0;
  wire timer1_carry__6_i_3__0_n_0;
  wire timer1_carry__6_n_2;
  wire timer1_carry__6_n_3;
  wire timer1_carry_i_1__0_n_0;
  wire timer1_carry_i_2__0_n_0;
  wire timer1_carry_i_3__0_n_0;
  wire timer1_carry_i_4__0_n_0;
  wire timer1_carry_n_0;
  wire timer1_carry_n_1;
  wire timer1_carry_n_2;
  wire timer1_carry_n_3;
  wire \timer[0]_i_1_n_0 ;
  wire \timer[0]_i_2_n_0 ;
  wire \timer[14]_i_1_n_0 ;
  wire \timer[16]_i_1_n_0 ;
  wire \timer[17]_i_1_n_0 ;
  wire \timer[18]_i_1_n_0 ;
  wire \timer[19]_i_1_n_0 ;
  wire \timer[19]_i_2_n_0 ;
  wire \timer[31]_i_1__0_n_0 ;
  wire \timer[6]_i_1__0_n_0 ;
  wire \timer[9]_i_1__0_n_0 ;
  wire \timer_reg[0]_0 ;
  wire \timer_reg[0]_1 ;
  wire \timer_reg[31]_0 ;
  wire \timer_reg[31]_1 ;
  wire \timer_reg[6]_0 ;
  wire \timer_reg[6]_1 ;
  wire [3:2]NLW_timer1_carry__6_CO_UNCONNECTED;
  wire [3:3]NLW_timer1_carry__6_O_UNCONNECTED;

  LUT4 #(
    .INIT(16'h8FA0)) 
    \FSM_state[1]_i_1 
       (.I0(FSM_state[0]),
        .I1(\FSM_state[1]_i_2__0_n_0 ),
        .I2(\FSM_state_reg[1]_0 ),
        .I3(FSM_state[1]),
        .O(\FSM_state[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_state[1]_i_10 
       (.I0(timer[7]),
        .I1(timer[6]),
        .I2(timer[9]),
        .I3(timer[8]),
        .O(\FSM_state[1]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_state[1]_i_11 
       (.I0(timer[15]),
        .I1(timer[14]),
        .I2(timer[17]),
        .I3(timer[16]),
        .O(\FSM_state[1]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_state[1]_i_2__0 
       (.I0(\FSM_state[1]_i_4_n_0 ),
        .I1(\FSM_state[1]_i_5_n_0 ),
        .I2(\FSM_state[1]_i_6_n_0 ),
        .I3(timer[0]),
        .O(\FSM_state[1]_i_2__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \FSM_state[1]_i_4 
       (.I0(\FSM_state[1]_i_7_n_0 ),
        .I1(\FSM_state[1]_i_8_n_0 ),
        .I2(timer[31]),
        .I3(timer[30]),
        .I4(timer[1]),
        .I5(\FSM_state[1]_i_9_n_0 ),
        .O(\FSM_state[1]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \FSM_state[1]_i_5 
       (.I0(timer[4]),
        .I1(timer[5]),
        .I2(timer[2]),
        .I3(timer[3]),
        .I4(\FSM_state[1]_i_10_n_0 ),
        .O(\FSM_state[1]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \FSM_state[1]_i_6 
       (.I0(timer[12]),
        .I1(timer[13]),
        .I2(timer[10]),
        .I3(timer[11]),
        .I4(\FSM_state[1]_i_11_n_0 ),
        .O(\FSM_state[1]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_state[1]_i_7 
       (.I0(timer[23]),
        .I1(timer[22]),
        .I2(timer[25]),
        .I3(timer[24]),
        .O(\FSM_state[1]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_state[1]_i_8 
       (.I0(timer[19]),
        .I1(timer[18]),
        .I2(timer[21]),
        .I3(timer[20]),
        .O(\FSM_state[1]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_state[1]_i_9 
       (.I0(timer[27]),
        .I1(timer[26]),
        .I2(timer[29]),
        .I3(timer[28]),
        .O(\FSM_state[1]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \FSM_state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_state_reg[0]_1 ),
        .Q(FSM_state[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \FSM_state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_state[1]_i_1_n_0 ),
        .Q(FSM_state[1]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \SCCB_interface_addr[7]_i_2 
       (.I0(FSM_state[0]),
        .I1(SCCB_ready),
        .I2(FSM_state[1]),
        .O(\FSM_state_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \SCCB_interface_addr_reg[0] 
       (.C(clk),
        .CE(E),
        .D(rom_dout[8]),
        .Q(Q[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \SCCB_interface_addr_reg[1] 
       (.C(clk),
        .CE(E),
        .D(rom_dout[9]),
        .Q(Q[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \SCCB_interface_addr_reg[2] 
       (.C(clk),
        .CE(E),
        .D(rom_dout[10]),
        .Q(Q[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \SCCB_interface_addr_reg[3] 
       (.C(clk),
        .CE(E),
        .D(rom_dout[11]),
        .Q(Q[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \SCCB_interface_addr_reg[4] 
       (.C(clk),
        .CE(E),
        .D(rom_dout[12]),
        .Q(Q[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \SCCB_interface_addr_reg[5] 
       (.C(clk),
        .CE(E),
        .D(rom_dout[13]),
        .Q(Q[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \SCCB_interface_addr_reg[6] 
       (.C(clk),
        .CE(E),
        .D(rom_dout[14]),
        .Q(Q[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \SCCB_interface_addr_reg[7] 
       (.C(clk),
        .CE(E),
        .D(rom_dout[15]),
        .Q(Q[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \SCCB_interface_data_reg[0] 
       (.C(clk),
        .CE(E),
        .D(rom_dout[0]),
        .Q(\SCCB_interface_data_reg[7]_0 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \SCCB_interface_data_reg[1] 
       (.C(clk),
        .CE(E),
        .D(rom_dout[1]),
        .Q(\SCCB_interface_data_reg[7]_0 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \SCCB_interface_data_reg[2] 
       (.C(clk),
        .CE(E),
        .D(rom_dout[2]),
        .Q(\SCCB_interface_data_reg[7]_0 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \SCCB_interface_data_reg[3] 
       (.C(clk),
        .CE(E),
        .D(rom_dout[3]),
        .Q(\SCCB_interface_data_reg[7]_0 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \SCCB_interface_data_reg[4] 
       (.C(clk),
        .CE(E),
        .D(rom_dout[4]),
        .Q(\SCCB_interface_data_reg[7]_0 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \SCCB_interface_data_reg[5] 
       (.C(clk),
        .CE(E),
        .D(rom_dout[5]),
        .Q(\SCCB_interface_data_reg[7]_0 [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \SCCB_interface_data_reg[6] 
       (.C(clk),
        .CE(E),
        .D(rom_dout[6]),
        .Q(\SCCB_interface_data_reg[7]_0 [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \SCCB_interface_data_reg[7] 
       (.C(clk),
        .CE(E),
        .D(rom_dout[7]),
        .Q(\SCCB_interface_data_reg[7]_0 [7]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h70777000)) 
    SCCB_interface_start_i_1
       (.I0(FSM_state[0]),
        .I1(FSM_state[1]),
        .I2(SCCB_ready),
        .I3(E),
        .I4(SCCB_start),
        .O(SCCB_interface_start_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    SCCB_interface_start_reg
       (.C(clk),
        .CE(1'b1),
        .D(SCCB_interface_start_i_1_n_0),
        .Q(SCCB_start),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hFE0C)) 
    done_i_1
       (.I0(reset),
        .I1(FSM_state[1]),
        .I2(FSM_state[0]),
        .I3(done),
        .O(done_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    done_reg
       (.C(clk),
        .CE(1'b1),
        .D(done_i_1_n_0),
        .Q(done),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h2FC0)) 
    \dout[0]_i_1 
       (.I0(rom_addr[2]),
        .I1(rom_addr[3]),
        .I2(rom_addr[0]),
        .I3(rom_addr[1]),
        .O(\rom_addr_reg[2]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h9830)) 
    \dout[10]_i_1 
       (.I0(rom_addr[3]),
        .I1(rom_addr[0]),
        .I2(rom_addr[2]),
        .I3(rom_addr[1]),
        .O(\rom_addr_reg[3]_6 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'hB684)) 
    \dout[11]_i_1 
       (.I0(rom_addr[1]),
        .I1(rom_addr[2]),
        .I2(rom_addr[0]),
        .I3(rom_addr[3]),
        .O(\rom_addr_reg[1]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'hFA3F)) 
    \dout[12]_i_1 
       (.I0(rom_addr[3]),
        .I1(rom_addr[0]),
        .I2(rom_addr[1]),
        .I3(rom_addr[2]),
        .O(\rom_addr_reg[3]_4 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \dout[13]_i_1 
       (.I0(rom_addr[0]),
        .I1(rom_addr[3]),
        .I2(rom_addr[1]),
        .O(\rom_addr_reg[0]_2 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'h0220)) 
    \dout[14]_i_1 
       (.I0(rom_addr[0]),
        .I1(rom_addr[3]),
        .I2(rom_addr[1]),
        .I3(rom_addr[2]),
        .O(\rom_addr_reg[0]_3 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \dout[15]_i_1 
       (.I0(rom_addr[5]),
        .I1(rom_addr[4]),
        .I2(rom_addr[7]),
        .I3(rom_addr[6]),
        .O(\rom_addr_reg[5]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h0100)) 
    \dout[15]_i_2 
       (.I0(rom_addr[3]),
        .I1(rom_addr[0]),
        .I2(rom_addr[1]),
        .I3(rom_addr[2]),
        .O(\rom_addr_reg[3]_7 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h30C2)) 
    \dout[1]_i_1 
       (.I0(rom_addr[2]),
        .I1(rom_addr[1]),
        .I2(rom_addr[3]),
        .I3(rom_addr[0]),
        .O(\rom_addr_reg[2]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h0086)) 
    \dout[2]_i_1 
       (.I0(rom_addr[0]),
        .I1(rom_addr[3]),
        .I2(rom_addr[2]),
        .I3(rom_addr[1]),
        .O(\rom_addr_reg[0]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'h0420)) 
    \dout[3]_i_1 
       (.I0(rom_addr[2]),
        .I1(rom_addr[1]),
        .I2(rom_addr[0]),
        .I3(rom_addr[3]),
        .O(\rom_addr_reg[2]_2 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h1064)) 
    \dout[4]_i_1 
       (.I0(rom_addr[3]),
        .I1(rom_addr[0]),
        .I2(rom_addr[1]),
        .I3(rom_addr[2]),
        .O(\rom_addr_reg[3]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'hE00A)) 
    \dout[5]_i_1 
       (.I0(rom_addr[3]),
        .I1(rom_addr[1]),
        .I2(rom_addr[2]),
        .I3(rom_addr[0]),
        .O(\rom_addr_reg[3]_2 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h2680)) 
    \dout[6]_i_1 
       (.I0(rom_addr[0]),
        .I1(rom_addr[3]),
        .I2(rom_addr[2]),
        .I3(rom_addr[1]),
        .O(\rom_addr_reg[0]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h0843)) 
    \dout[7]_i_1 
       (.I0(rom_addr[3]),
        .I1(rom_addr[0]),
        .I2(rom_addr[1]),
        .I3(rom_addr[2]),
        .O(\rom_addr_reg[3]_5 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h3818)) 
    \dout[8]_i_1 
       (.I0(rom_addr[3]),
        .I1(rom_addr[0]),
        .I2(rom_addr[1]),
        .I3(rom_addr[2]),
        .O(\rom_addr_reg[3]_3 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h9E27)) 
    \dout[9]_i_1 
       (.I0(rom_addr[3]),
        .I1(rom_addr[0]),
        .I2(rom_addr[1]),
        .I3(rom_addr[2]),
        .O(\rom_addr_reg[3]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rom_addr[0]_i_1 
       (.I0(rom_addr[0]),
        .O(\rom_addr[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rom_addr[1]_i_1 
       (.I0(rom_addr[0]),
        .I1(rom_addr[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \rom_addr[2]_i_1 
       (.I0(rom_addr[0]),
        .I1(rom_addr[1]),
        .I2(rom_addr[2]),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h6CCC)) 
    \rom_addr[3]_i_1 
       (.I0(rom_addr[0]),
        .I1(rom_addr[3]),
        .I2(rom_addr[1]),
        .I3(rom_addr[2]),
        .O(p_0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \rom_addr[4]_i_1 
       (.I0(rom_addr[1]),
        .I1(rom_addr[2]),
        .I2(rom_addr[0]),
        .I3(rom_addr[3]),
        .I4(rom_addr[4]),
        .O(p_0_in[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \rom_addr[5]_i_1 
       (.I0(rom_addr[4]),
        .I1(rom_addr[3]),
        .I2(rom_addr[0]),
        .I3(rom_addr[2]),
        .I4(rom_addr[1]),
        .I5(rom_addr[5]),
        .O(p_0_in[5]));
  LUT6 #(
    .INIT(64'hDFFFFFFF20000000)) 
    \rom_addr[6]_i_1 
       (.I0(rom_addr[5]),
        .I1(\rom_addr[7]_i_6_n_0 ),
        .I2(rom_addr[0]),
        .I3(rom_addr[3]),
        .I4(rom_addr[4]),
        .I5(rom_addr[6]),
        .O(p_0_in[6]));
  LUT2 #(
    .INIT(4'h1)) 
    \rom_addr[7]_i_1 
       (.I0(FSM_state[0]),
        .I1(FSM_state[1]),
        .O(\rom_addr[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFF002000)) 
    \rom_addr[7]_i_2 
       (.I0(SCCB_ready),
        .I1(FSM_state[1]),
        .I2(\timer_reg[31]_0 ),
        .I3(FSM_state[0]),
        .I4(\rom_addr_reg[0]_4 ),
        .O(\rom_addr[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFF7FFFF00080000)) 
    \rom_addr[7]_i_3 
       (.I0(rom_addr[6]),
        .I1(rom_addr[4]),
        .I2(\rom_addr[7]_i_5_n_0 ),
        .I3(\rom_addr[7]_i_6_n_0 ),
        .I4(rom_addr[5]),
        .I5(rom_addr[7]),
        .O(p_0_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \rom_addr[7]_i_5 
       (.I0(rom_addr[0]),
        .I1(rom_addr[3]),
        .O(\rom_addr[7]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \rom_addr[7]_i_6 
       (.I0(rom_addr[1]),
        .I1(rom_addr[2]),
        .O(\rom_addr[7]_i_6_n_0 ));
  FDRE \rom_addr_reg[0] 
       (.C(clk),
        .CE(\rom_addr[7]_i_2_n_0 ),
        .D(\rom_addr[0]_i_1_n_0 ),
        .Q(rom_addr[0]),
        .R(\rom_addr[7]_i_1_n_0 ));
  FDRE \rom_addr_reg[1] 
       (.C(clk),
        .CE(\rom_addr[7]_i_2_n_0 ),
        .D(p_0_in[1]),
        .Q(rom_addr[1]),
        .R(\rom_addr[7]_i_1_n_0 ));
  FDRE \rom_addr_reg[2] 
       (.C(clk),
        .CE(\rom_addr[7]_i_2_n_0 ),
        .D(p_0_in[2]),
        .Q(rom_addr[2]),
        .R(\rom_addr[7]_i_1_n_0 ));
  FDRE \rom_addr_reg[3] 
       (.C(clk),
        .CE(\rom_addr[7]_i_2_n_0 ),
        .D(p_0_in[3]),
        .Q(rom_addr[3]),
        .R(\rom_addr[7]_i_1_n_0 ));
  FDRE \rom_addr_reg[4] 
       (.C(clk),
        .CE(\rom_addr[7]_i_2_n_0 ),
        .D(p_0_in[4]),
        .Q(rom_addr[4]),
        .R(\rom_addr[7]_i_1_n_0 ));
  FDRE \rom_addr_reg[5] 
       (.C(clk),
        .CE(\rom_addr[7]_i_2_n_0 ),
        .D(p_0_in[5]),
        .Q(rom_addr[5]),
        .R(\rom_addr[7]_i_1_n_0 ));
  FDRE \rom_addr_reg[6] 
       (.C(clk),
        .CE(\rom_addr[7]_i_2_n_0 ),
        .D(p_0_in[6]),
        .Q(rom_addr[6]),
        .R(\rom_addr[7]_i_1_n_0 ));
  FDRE \rom_addr_reg[7] 
       (.C(clk),
        .CE(\rom_addr[7]_i_2_n_0 ),
        .D(p_0_in[7]),
        .Q(rom_addr[7]),
        .R(\rom_addr[7]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 timer1_carry
       (.CI(1'b0),
        .CO({timer1_carry_n_0,timer1_carry_n_1,timer1_carry_n_2,timer1_carry_n_3}),
        .CYINIT(timer[0]),
        .DI(timer[4:1]),
        .O(data0[4:1]),
        .S({timer1_carry_i_1__0_n_0,timer1_carry_i_2__0_n_0,timer1_carry_i_3__0_n_0,timer1_carry_i_4__0_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 timer1_carry__0
       (.CI(timer1_carry_n_0),
        .CO({timer1_carry__0_n_0,timer1_carry__0_n_1,timer1_carry__0_n_2,timer1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(timer[8:5]),
        .O(data0[8:5]),
        .S({timer1_carry__0_i_1__0_n_0,timer1_carry__0_i_2__0_n_0,timer1_carry__0_i_3__0_n_0,timer1_carry__0_i_4__0_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__0_i_1__0
       (.I0(timer[8]),
        .O(timer1_carry__0_i_1__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__0_i_2__0
       (.I0(timer[7]),
        .O(timer1_carry__0_i_2__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__0_i_3__0
       (.I0(timer[6]),
        .O(timer1_carry__0_i_3__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__0_i_4__0
       (.I0(timer[5]),
        .O(timer1_carry__0_i_4__0_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 timer1_carry__1
       (.CI(timer1_carry__0_n_0),
        .CO({timer1_carry__1_n_0,timer1_carry__1_n_1,timer1_carry__1_n_2,timer1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(timer[12:9]),
        .O(data0[12:9]),
        .S({timer1_carry__1_i_1__0_n_0,timer1_carry__1_i_2__0_n_0,timer1_carry__1_i_3__0_n_0,timer1_carry__1_i_4__0_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__1_i_1__0
       (.I0(timer[12]),
        .O(timer1_carry__1_i_1__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__1_i_2__0
       (.I0(timer[11]),
        .O(timer1_carry__1_i_2__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__1_i_3__0
       (.I0(timer[10]),
        .O(timer1_carry__1_i_3__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__1_i_4__0
       (.I0(timer[9]),
        .O(timer1_carry__1_i_4__0_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 timer1_carry__2
       (.CI(timer1_carry__1_n_0),
        .CO({timer1_carry__2_n_0,timer1_carry__2_n_1,timer1_carry__2_n_2,timer1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(timer[16:13]),
        .O(data0[16:13]),
        .S({timer1_carry__2_i_1__0_n_0,timer1_carry__2_i_2__0_n_0,timer1_carry__2_i_3__0_n_0,timer1_carry__2_i_4__0_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__2_i_1__0
       (.I0(timer[16]),
        .O(timer1_carry__2_i_1__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__2_i_2__0
       (.I0(timer[15]),
        .O(timer1_carry__2_i_2__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__2_i_3__0
       (.I0(timer[14]),
        .O(timer1_carry__2_i_3__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__2_i_4__0
       (.I0(timer[13]),
        .O(timer1_carry__2_i_4__0_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 timer1_carry__3
       (.CI(timer1_carry__2_n_0),
        .CO({timer1_carry__3_n_0,timer1_carry__3_n_1,timer1_carry__3_n_2,timer1_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(timer[20:17]),
        .O(data0[20:17]),
        .S({timer1_carry__3_i_1__0_n_0,timer1_carry__3_i_2__0_n_0,timer1_carry__3_i_3__0_n_0,timer1_carry__3_i_4__0_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__3_i_1__0
       (.I0(timer[20]),
        .O(timer1_carry__3_i_1__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__3_i_2__0
       (.I0(timer[19]),
        .O(timer1_carry__3_i_2__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__3_i_3__0
       (.I0(timer[18]),
        .O(timer1_carry__3_i_3__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__3_i_4__0
       (.I0(timer[17]),
        .O(timer1_carry__3_i_4__0_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 timer1_carry__4
       (.CI(timer1_carry__3_n_0),
        .CO({timer1_carry__4_n_0,timer1_carry__4_n_1,timer1_carry__4_n_2,timer1_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(timer[24:21]),
        .O(data0[24:21]),
        .S({timer1_carry__4_i_1__0_n_0,timer1_carry__4_i_2__0_n_0,timer1_carry__4_i_3__0_n_0,timer1_carry__4_i_4__0_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__4_i_1__0
       (.I0(timer[24]),
        .O(timer1_carry__4_i_1__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__4_i_2__0
       (.I0(timer[23]),
        .O(timer1_carry__4_i_2__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__4_i_3__0
       (.I0(timer[22]),
        .O(timer1_carry__4_i_3__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__4_i_4__0
       (.I0(timer[21]),
        .O(timer1_carry__4_i_4__0_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 timer1_carry__5
       (.CI(timer1_carry__4_n_0),
        .CO({timer1_carry__5_n_0,timer1_carry__5_n_1,timer1_carry__5_n_2,timer1_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(timer[28:25]),
        .O(data0[28:25]),
        .S({timer1_carry__5_i_1__0_n_0,timer1_carry__5_i_2__0_n_0,timer1_carry__5_i_3__0_n_0,timer1_carry__5_i_4__0_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__5_i_1__0
       (.I0(timer[28]),
        .O(timer1_carry__5_i_1__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__5_i_2__0
       (.I0(timer[27]),
        .O(timer1_carry__5_i_2__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__5_i_3__0
       (.I0(timer[26]),
        .O(timer1_carry__5_i_3__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__5_i_4__0
       (.I0(timer[25]),
        .O(timer1_carry__5_i_4__0_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 timer1_carry__6
       (.CI(timer1_carry__5_n_0),
        .CO({NLW_timer1_carry__6_CO_UNCONNECTED[3:2],timer1_carry__6_n_2,timer1_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,timer[30:29]}),
        .O({NLW_timer1_carry__6_O_UNCONNECTED[3],data0[31:29]}),
        .S({1'b0,timer1_carry__6_i_1__0_n_0,timer1_carry__6_i_2__0_n_0,timer1_carry__6_i_3__0_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__6_i_1__0
       (.I0(timer[31]),
        .O(timer1_carry__6_i_1__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__6_i_2__0
       (.I0(timer[30]),
        .O(timer1_carry__6_i_2__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__6_i_3__0
       (.I0(timer[29]),
        .O(timer1_carry__6_i_3__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry_i_1__0
       (.I0(timer[4]),
        .O(timer1_carry_i_1__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry_i_2__0
       (.I0(timer[3]),
        .O(timer1_carry_i_2__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry_i_3__0
       (.I0(timer[2]),
        .O(timer1_carry_i_3__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry_i_4__0
       (.I0(timer[1]),
        .O(timer1_carry_i_4__0_n_0));
  LUT6 #(
    .INIT(64'h000F0F0F88808080)) 
    \timer[0]_i_1 
       (.I0(FSM_state[1]),
        .I1(\timer[0]_i_2_n_0 ),
        .I2(\timer_reg[0]_1 ),
        .I3(FSM_state[0]),
        .I4(\timer_reg[0]_0 ),
        .I5(timer[0]),
        .O(\timer[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \timer[0]_i_2 
       (.I0(\FSM_state[1]_i_6_n_0 ),
        .I1(\FSM_state[1]_i_5_n_0 ),
        .I2(\FSM_state[1]_i_4_n_0 ),
        .O(\timer[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \timer[14]_i_1 
       (.I0(FSM_state[1]),
        .I1(\FSM_state[1]_i_2__0_n_0 ),
        .I2(data0[14]),
        .O(\timer[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \timer[16]_i_1 
       (.I0(FSM_state[1]),
        .I1(\FSM_state[1]_i_2__0_n_0 ),
        .I2(data0[16]),
        .O(\timer[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \timer[17]_i_1 
       (.I0(FSM_state[1]),
        .I1(\FSM_state[1]_i_2__0_n_0 ),
        .I2(data0[17]),
        .O(\timer[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \timer[18]_i_1 
       (.I0(FSM_state[1]),
        .I1(\FSM_state[1]_i_2__0_n_0 ),
        .I2(data0[18]),
        .O(\timer[18]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0400)) 
    \timer[19]_i_1 
       (.I0(FSM_state[1]),
        .I1(\timer_reg[6]_0 ),
        .I2(\timer_reg[6]_1 ),
        .I3(FSM_state[0]),
        .O(\timer[19]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \timer[19]_i_2 
       (.I0(FSM_state[1]),
        .I1(\FSM_state[1]_i_2__0_n_0 ),
        .I2(data0[19]),
        .O(\timer[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000C888C888C888)) 
    \timer[31]_i_1__0 
       (.I0(\timer_reg[0]_0 ),
        .I1(FSM_state[0]),
        .I2(\timer_reg[31]_0 ),
        .I3(SCCB_ready),
        .I4(FSM_state[1]),
        .I5(\FSM_state[1]_i_2__0_n_0 ),
        .O(\timer[31]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \timer[6]_i_1__0 
       (.I0(FSM_state[1]),
        .I1(\FSM_state[1]_i_2__0_n_0 ),
        .I2(data0[6]),
        .O(\timer[6]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \timer[9]_i_1__0 
       (.I0(FSM_state[1]),
        .I1(\FSM_state[1]_i_2__0_n_0 ),
        .I2(data0[9]),
        .O(\timer[9]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\timer[0]_i_1_n_0 ),
        .Q(timer[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[10] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[10]),
        .Q(timer[10]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[11] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[11]),
        .Q(timer[11]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[12] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[12]),
        .Q(timer[12]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[13] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[13]),
        .Q(timer[13]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDSE #(
    .INIT(1'b0)) 
    \timer_reg[14] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(\timer[14]_i_1_n_0 ),
        .Q(timer[14]),
        .S(\timer[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[15] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[15]),
        .Q(timer[15]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDSE #(
    .INIT(1'b0)) 
    \timer_reg[16] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(\timer[16]_i_1_n_0 ),
        .Q(timer[16]),
        .S(\timer[19]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b0)) 
    \timer_reg[17] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(\timer[17]_i_1_n_0 ),
        .Q(timer[17]),
        .S(\timer[19]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b0)) 
    \timer_reg[18] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(\timer[18]_i_1_n_0 ),
        .Q(timer[18]),
        .S(\timer[19]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b0)) 
    \timer_reg[19] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(\timer[19]_i_2_n_0 ),
        .Q(timer[19]),
        .S(\timer[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[1] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[1]),
        .Q(timer[1]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[20] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[20]),
        .Q(timer[20]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[21] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[21]),
        .Q(timer[21]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[22] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[22]),
        .Q(timer[22]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[23] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[23]),
        .Q(timer[23]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[24] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[24]),
        .Q(timer[24]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[25] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[25]),
        .Q(timer[25]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[26] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[26]),
        .Q(timer[26]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[27] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[27]),
        .Q(timer[27]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[28] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[28]),
        .Q(timer[28]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[29] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[29]),
        .Q(timer[29]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[2] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[2]),
        .Q(timer[2]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[30] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[30]),
        .Q(timer[30]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[31] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[31]),
        .Q(timer[31]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[3] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[3]),
        .Q(timer[3]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[4] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[4]),
        .Q(timer[4]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[5] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[5]),
        .Q(timer[5]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDSE #(
    .INIT(1'b0)) 
    \timer_reg[6] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(\timer[6]_i_1__0_n_0 ),
        .Q(timer[6]),
        .S(\timer[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[7] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[7]),
        .Q(timer[7]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[8] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(data0[8]),
        .Q(timer[8]),
        .R(\timer[31]_i_1__0_n_0 ));
  FDSE #(
    .INIT(1'b0)) 
    \timer_reg[9] 
       (.C(clk),
        .CE(\timer_reg[31]_1 ),
        .D(\timer[9]_i_1__0_n_0 ),
        .Q(timer[9]),
        .S(\timer[19]_i_1_n_0 ));
endmodule

(* ORIG_REF_NAME = "OV7670_config_rom" *) 
module ov7670_top_camera_configure_0_0_OV7670_config_rom
   (reset_0,
    \dout_reg[9]_0 ,
    ready_reg,
    ready_reg_0,
    \dout_reg[1]_0 ,
    \dout_reg[0]_0 ,
    \FSM_state_reg[0] ,
    E,
    rom_dout,
    \dout_reg[0]_1 ,
    \dout_reg[1]_1 ,
    reset,
    FSM_state,
    SCCB_ready,
    \SCCB_interface_data_reg[0] ,
    \dout_reg[15]_0 ,
    \dout_reg[15]_1 ,
    clk,
    \dout_reg[14]_0 ,
    \dout_reg[13]_0 ,
    \dout_reg[12]_0 ,
    \dout_reg[11]_0 ,
    \dout_reg[10]_0 ,
    \dout_reg[9]_1 ,
    \dout_reg[8]_0 ,
    \dout_reg[7]_0 ,
    \dout_reg[6]_0 ,
    \dout_reg[5]_0 ,
    \dout_reg[4]_0 ,
    \dout_reg[3]_0 ,
    \dout_reg[2]_0 ,
    \dout_reg[1]_2 ,
    \dout_reg[0]_2 );
  output reset_0;
  output \dout_reg[9]_0 ;
  output ready_reg;
  output ready_reg_0;
  output \dout_reg[1]_0 ;
  output \dout_reg[0]_0 ;
  output \FSM_state_reg[0] ;
  output [0:0]E;
  output [15:0]rom_dout;
  output \dout_reg[0]_1 ;
  output \dout_reg[1]_1 ;
  input reset;
  input [1:0]FSM_state;
  input SCCB_ready;
  input \SCCB_interface_data_reg[0] ;
  input \dout_reg[15]_0 ;
  input \dout_reg[15]_1 ;
  input clk;
  input \dout_reg[14]_0 ;
  input \dout_reg[13]_0 ;
  input \dout_reg[12]_0 ;
  input \dout_reg[11]_0 ;
  input \dout_reg[10]_0 ;
  input \dout_reg[9]_1 ;
  input \dout_reg[8]_0 ;
  input \dout_reg[7]_0 ;
  input \dout_reg[6]_0 ;
  input \dout_reg[5]_0 ;
  input \dout_reg[4]_0 ;
  input \dout_reg[3]_0 ;
  input \dout_reg[2]_0 ;
  input \dout_reg[1]_2 ;
  input \dout_reg[0]_2 ;

  wire [0:0]E;
  wire [1:0]FSM_state;
  wire \FSM_state[0]_i_2__0_n_0 ;
  wire \FSM_state[0]_i_4_n_0 ;
  wire \FSM_state[0]_i_5_n_0 ;
  wire \FSM_state_reg[0] ;
  wire \SCCB_interface_data_reg[0] ;
  wire SCCB_ready;
  wire clk;
  wire \dout_reg[0]_0 ;
  wire \dout_reg[0]_1 ;
  wire \dout_reg[0]_2 ;
  wire \dout_reg[10]_0 ;
  wire \dout_reg[11]_0 ;
  wire \dout_reg[12]_0 ;
  wire \dout_reg[13]_0 ;
  wire \dout_reg[14]_0 ;
  wire \dout_reg[15]_0 ;
  wire \dout_reg[15]_1 ;
  wire \dout_reg[1]_0 ;
  wire \dout_reg[1]_1 ;
  wire \dout_reg[1]_2 ;
  wire \dout_reg[2]_0 ;
  wire \dout_reg[3]_0 ;
  wire \dout_reg[4]_0 ;
  wire \dout_reg[5]_0 ;
  wire \dout_reg[6]_0 ;
  wire \dout_reg[7]_0 ;
  wire \dout_reg[8]_0 ;
  wire \dout_reg[9]_0 ;
  wire \dout_reg[9]_1 ;
  wire ready_reg;
  wire ready_reg_0;
  wire reset;
  wire reset_0;
  wire [15:0]rom_dout;

  LUT6 #(
    .INIT(64'hFFFCFFFF00550000)) 
    \FSM_state[0]_i_1 
       (.I0(reset),
        .I1(\FSM_state[0]_i_2__0_n_0 ),
        .I2(\dout_reg[9]_0 ),
        .I3(FSM_state[1]),
        .I4(ready_reg),
        .I5(FSM_state[0]),
        .O(reset_0));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \FSM_state[0]_i_2__0 
       (.I0(rom_dout[0]),
        .I1(rom_dout[2]),
        .I2(rom_dout[3]),
        .I3(rom_dout[1]),
        .O(\FSM_state[0]_i_2__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFBFFFFFFF)) 
    \FSM_state[0]_i_3__0 
       (.I0(\FSM_state[0]_i_4_n_0 ),
        .I1(rom_dout[9]),
        .I2(rom_dout[8]),
        .I3(rom_dout[11]),
        .I4(rom_dout[10]),
        .I5(\FSM_state[0]_i_5_n_0 ),
        .O(\dout_reg[9]_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \FSM_state[0]_i_4 
       (.I0(rom_dout[13]),
        .I1(rom_dout[12]),
        .I2(rom_dout[15]),
        .I3(rom_dout[14]),
        .O(\FSM_state[0]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \FSM_state[0]_i_5 
       (.I0(rom_dout[5]),
        .I1(rom_dout[4]),
        .I2(rom_dout[7]),
        .I3(rom_dout[6]),
        .O(\FSM_state[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFCFFFCFDF)) 
    \FSM_state[1]_i_3__0 
       (.I0(\FSM_state[0]_i_2__0_n_0 ),
        .I1(SCCB_ready),
        .I2(FSM_state[0]),
        .I3(\dout_reg[9]_0 ),
        .I4(\dout_reg[0]_1 ),
        .I5(FSM_state[1]),
        .O(ready_reg));
  LUT6 #(
    .INIT(64'h8CCCCCCCCCCCCCC8)) 
    \SCCB_interface_addr[7]_i_1 
       (.I0(\dout_reg[9]_0 ),
        .I1(\SCCB_interface_data_reg[0] ),
        .I2(rom_dout[0]),
        .I3(rom_dout[2]),
        .I4(rom_dout[3]),
        .I5(rom_dout[1]),
        .O(E));
  FDSE \dout_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\dout_reg[0]_2 ),
        .Q(rom_dout[0]),
        .S(\dout_reg[15]_0 ));
  FDSE \dout_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\dout_reg[10]_0 ),
        .Q(rom_dout[10]),
        .S(\dout_reg[15]_0 ));
  FDSE \dout_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\dout_reg[11]_0 ),
        .Q(rom_dout[11]),
        .S(\dout_reg[15]_0 ));
  FDSE \dout_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\dout_reg[12]_0 ),
        .Q(rom_dout[12]),
        .S(\dout_reg[15]_0 ));
  FDSE \dout_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\dout_reg[13]_0 ),
        .Q(rom_dout[13]),
        .S(\dout_reg[15]_0 ));
  FDSE \dout_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\dout_reg[14]_0 ),
        .Q(rom_dout[14]),
        .S(\dout_reg[15]_0 ));
  FDSE \dout_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\dout_reg[15]_1 ),
        .Q(rom_dout[15]),
        .S(\dout_reg[15]_0 ));
  FDSE \dout_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\dout_reg[1]_2 ),
        .Q(rom_dout[1]),
        .S(\dout_reg[15]_0 ));
  FDSE \dout_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\dout_reg[2]_0 ),
        .Q(rom_dout[2]),
        .S(\dout_reg[15]_0 ));
  FDSE \dout_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\dout_reg[3]_0 ),
        .Q(rom_dout[3]),
        .S(\dout_reg[15]_0 ));
  FDSE \dout_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\dout_reg[4]_0 ),
        .Q(rom_dout[4]),
        .S(\dout_reg[15]_0 ));
  FDSE \dout_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\dout_reg[5]_0 ),
        .Q(rom_dout[5]),
        .S(\dout_reg[15]_0 ));
  FDSE \dout_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\dout_reg[6]_0 ),
        .Q(rom_dout[6]),
        .S(\dout_reg[15]_0 ));
  FDSE \dout_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\dout_reg[7]_0 ),
        .Q(rom_dout[7]),
        .S(\dout_reg[15]_0 ));
  FDSE \dout_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\dout_reg[8]_0 ),
        .Q(rom_dout[8]),
        .S(\dout_reg[15]_0 ));
  FDSE \dout_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\dout_reg[9]_1 ),
        .Q(rom_dout[9]),
        .S(\dout_reg[15]_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \rom_addr[7]_i_4 
       (.I0(rom_dout[1]),
        .I1(rom_dout[3]),
        .I2(rom_dout[2]),
        .I3(rom_dout[0]),
        .I4(FSM_state[1]),
        .I5(\dout_reg[9]_0 ),
        .O(\dout_reg[1]_1 ));
  LUT4 #(
    .INIT(16'hE000)) 
    \timer[0]_i_3 
       (.I0(\dout_reg[9]_0 ),
        .I1(\FSM_state[0]_i_2__0_n_0 ),
        .I2(FSM_state[0]),
        .I3(SCCB_ready),
        .O(\FSM_state_reg[0] ));
  LUT4 #(
    .INIT(16'h0001)) 
    \timer[19]_i_3 
       (.I0(rom_dout[0]),
        .I1(rom_dout[2]),
        .I2(rom_dout[3]),
        .I3(rom_dout[1]),
        .O(\dout_reg[0]_1 ));
  LUT4 #(
    .INIT(16'hF080)) 
    \timer[31]_i_2 
       (.I0(SCCB_ready),
        .I1(\dout_reg[1]_0 ),
        .I2(FSM_state[0]),
        .I3(\dout_reg[0]_0 ),
        .O(ready_reg_0));
  LUT6 #(
    .INIT(64'hFFFFFFFF00000001)) 
    \timer[31]_i_3 
       (.I0(\dout_reg[9]_0 ),
        .I1(rom_dout[0]),
        .I2(rom_dout[2]),
        .I3(rom_dout[3]),
        .I4(rom_dout[1]),
        .I5(FSM_state[1]),
        .O(\dout_reg[0]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \timer[31]_i_4 
       (.I0(rom_dout[1]),
        .I1(rom_dout[3]),
        .I2(rom_dout[2]),
        .I3(rom_dout[0]),
        .I4(\dout_reg[9]_0 ),
        .O(\dout_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "SCCB_interface" *) 
module ov7670_top_camera_configure_0_0_SCCB_interface
   (sioc,
    siod,
    SCCB_ready,
    clk,
    Q,
    \latched_address_reg[7]_0 ,
    SCCB_start);
  output sioc;
  output siod;
  output SCCB_ready;
  input clk;
  input [7:0]Q;
  input [7:0]\latched_address_reg[7]_0 ;
  input SCCB_start;

  wire [3:0]FSM_return_state;
  wire \FSM_return_state[3]_i_1_n_0 ;
  wire \FSM_return_state_reg_n_0_[0] ;
  wire \FSM_return_state_reg_n_0_[1] ;
  wire \FSM_return_state_reg_n_0_[2] ;
  wire \FSM_return_state_reg_n_0_[3] ;
  wire [3:0]FSM_state;
  wire \FSM_state[0]_i_2_n_0 ;
  wire \FSM_state[0]_i_3_n_0 ;
  wire \FSM_state[1]_i_2_n_0 ;
  wire \FSM_state[1]_i_3_n_0 ;
  wire \FSM_state[2]_i_2_n_0 ;
  wire \FSM_state[3]_i_1_n_0 ;
  wire \FSM_state[3]_i_3_n_0 ;
  wire \FSM_state[3]_i_4_n_0 ;
  wire \FSM_state[3]_i_5_n_0 ;
  wire \FSM_state[3]_i_6_n_0 ;
  wire \FSM_state[3]_i_7_n_0 ;
  wire \FSM_state[3]_i_8_n_0 ;
  wire \FSM_state[3]_i_9_n_0 ;
  wire \FSM_state_reg_n_0_[0] ;
  wire \FSM_state_reg_n_0_[1] ;
  wire \FSM_state_reg_n_0_[2] ;
  wire \FSM_state_reg_n_0_[3] ;
  wire [7:0]Q;
  wire SCCB_SIOC_oe;
  wire SCCB_SIOD_oe;
  wire SCCB_ready;
  wire SCCB_start;
  wire SIOC_oe_i_1_n_0;
  wire SIOD_oe_i_1_n_0;
  wire SIOD_oe_i_2_n_0;
  wire [1:0]byte_counter;
  wire \byte_counter[0]_i_1_n_0 ;
  wire \byte_counter[1]_i_1_n_0 ;
  wire [3:0]byte_index;
  wire \byte_index[0]_i_1_n_0 ;
  wire \byte_index[1]_i_1_n_0 ;
  wire \byte_index[2]_i_1_n_0 ;
  wire \byte_index[3]_i_1_n_0 ;
  wire \byte_index[3]_i_2_n_0 ;
  wire clk;
  wire [31:1]data0;
  wire [7:0]latched_address;
  wire [7:0]\latched_address_reg[7]_0 ;
  wire latched_data;
  wire \latched_data_reg_n_0_[0] ;
  wire \latched_data_reg_n_0_[1] ;
  wire \latched_data_reg_n_0_[2] ;
  wire \latched_data_reg_n_0_[3] ;
  wire \latched_data_reg_n_0_[4] ;
  wire \latched_data_reg_n_0_[5] ;
  wire \latched_data_reg_n_0_[6] ;
  wire \latched_data_reg_n_0_[7] ;
  wire [10:1]p_1_in;
  wire ready_i_1_n_0;
  wire sioc;
  wire siod;
  wire [31:0]timer;
  wire timer1_carry__0_i_1_n_0;
  wire timer1_carry__0_i_2_n_0;
  wire timer1_carry__0_i_3_n_0;
  wire timer1_carry__0_i_4_n_0;
  wire timer1_carry__0_n_0;
  wire timer1_carry__0_n_1;
  wire timer1_carry__0_n_2;
  wire timer1_carry__0_n_3;
  wire timer1_carry__1_i_1_n_0;
  wire timer1_carry__1_i_2_n_0;
  wire timer1_carry__1_i_3_n_0;
  wire timer1_carry__1_i_4_n_0;
  wire timer1_carry__1_n_0;
  wire timer1_carry__1_n_1;
  wire timer1_carry__1_n_2;
  wire timer1_carry__1_n_3;
  wire timer1_carry__2_i_1_n_0;
  wire timer1_carry__2_i_2_n_0;
  wire timer1_carry__2_i_3_n_0;
  wire timer1_carry__2_i_4_n_0;
  wire timer1_carry__2_n_0;
  wire timer1_carry__2_n_1;
  wire timer1_carry__2_n_2;
  wire timer1_carry__2_n_3;
  wire timer1_carry__3_i_1_n_0;
  wire timer1_carry__3_i_2_n_0;
  wire timer1_carry__3_i_3_n_0;
  wire timer1_carry__3_i_4_n_0;
  wire timer1_carry__3_n_0;
  wire timer1_carry__3_n_1;
  wire timer1_carry__3_n_2;
  wire timer1_carry__3_n_3;
  wire timer1_carry__4_i_1_n_0;
  wire timer1_carry__4_i_2_n_0;
  wire timer1_carry__4_i_3_n_0;
  wire timer1_carry__4_i_4_n_0;
  wire timer1_carry__4_n_0;
  wire timer1_carry__4_n_1;
  wire timer1_carry__4_n_2;
  wire timer1_carry__4_n_3;
  wire timer1_carry__5_i_1_n_0;
  wire timer1_carry__5_i_2_n_0;
  wire timer1_carry__5_i_3_n_0;
  wire timer1_carry__5_i_4_n_0;
  wire timer1_carry__5_n_0;
  wire timer1_carry__5_n_1;
  wire timer1_carry__5_n_2;
  wire timer1_carry__5_n_3;
  wire timer1_carry__6_i_1_n_0;
  wire timer1_carry__6_i_2_n_0;
  wire timer1_carry__6_i_3_n_0;
  wire timer1_carry__6_n_2;
  wire timer1_carry__6_n_3;
  wire timer1_carry_i_1_n_0;
  wire timer1_carry_i_2_n_0;
  wire timer1_carry_i_3_n_0;
  wire timer1_carry_i_4_n_0;
  wire timer1_carry_n_0;
  wire timer1_carry_n_1;
  wire timer1_carry_n_2;
  wire timer1_carry_n_3;
  wire \timer[0]_i_1__0_n_0 ;
  wire \timer[10]_i_10_n_0 ;
  wire \timer[10]_i_1_n_0 ;
  wire \timer[10]_i_3_n_0 ;
  wire \timer[10]_i_4_n_0 ;
  wire \timer[10]_i_5_n_0 ;
  wire \timer[10]_i_6_n_0 ;
  wire \timer[10]_i_7_n_0 ;
  wire \timer[10]_i_8_n_0 ;
  wire \timer[10]_i_9_n_0 ;
  wire \timer[31]_i_1_n_0 ;
  wire [7:0]tx_byte;
  wire \tx_byte[0]_i_1_n_0 ;
  wire \tx_byte[1]_i_1_n_0 ;
  wire \tx_byte[2]_i_1_n_0 ;
  wire \tx_byte[3]_i_1_n_0 ;
  wire \tx_byte[4]_i_1_n_0 ;
  wire \tx_byte[5]_i_1_n_0 ;
  wire \tx_byte[6]_i_1_n_0 ;
  wire \tx_byte[7]_i_1_n_0 ;
  wire \tx_byte[7]_i_2_n_0 ;
  wire [3:2]NLW_timer1_carry__6_CO_UNCONNECTED;
  wire [3:3]NLW_timer1_carry__6_O_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h2322)) 
    \FSM_return_state[0]_i_1 
       (.I0(\FSM_state_reg_n_0_[3] ),
        .I1(\FSM_state_reg_n_0_[0] ),
        .I2(\FSM_state_reg_n_0_[1] ),
        .I3(\FSM_state_reg_n_0_[2] ),
        .O(FSM_return_state[0]));
  LUT4 #(
    .INIT(16'h3C0D)) 
    \FSM_return_state[1]_i_1 
       (.I0(\FSM_state_reg_n_0_[2] ),
        .I1(\FSM_state_reg_n_0_[0] ),
        .I2(\FSM_state_reg_n_0_[1] ),
        .I3(\FSM_state_reg_n_0_[3] ),
        .O(FSM_return_state[1]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h14)) 
    \FSM_return_state[2]_i_1 
       (.I0(\FSM_state_reg_n_0_[3] ),
        .I1(\FSM_state_reg_n_0_[1] ),
        .I2(\FSM_state_reg_n_0_[2] ),
        .O(FSM_return_state[2]));
  LUT4 #(
    .INIT(16'h0DFC)) 
    \FSM_return_state[3]_i_1 
       (.I0(\FSM_state_reg_n_0_[1] ),
        .I1(\FSM_state_reg_n_0_[0] ),
        .I2(\FSM_state_reg_n_0_[3] ),
        .I3(\FSM_state_reg_n_0_[2] ),
        .O(\FSM_return_state[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h5FC0)) 
    \FSM_return_state[3]_i_2 
       (.I0(\FSM_state_reg_n_0_[0] ),
        .I1(\FSM_state_reg_n_0_[2] ),
        .I2(\FSM_state_reg_n_0_[1] ),
        .I3(\FSM_state_reg_n_0_[3] ),
        .O(FSM_return_state[3]));
  FDRE #(
    .INIT(1'b0)) 
    \FSM_return_state_reg[0] 
       (.C(clk),
        .CE(\FSM_return_state[3]_i_1_n_0 ),
        .D(FSM_return_state[0]),
        .Q(\FSM_return_state_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \FSM_return_state_reg[1] 
       (.C(clk),
        .CE(\FSM_return_state[3]_i_1_n_0 ),
        .D(FSM_return_state[1]),
        .Q(\FSM_return_state_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \FSM_return_state_reg[2] 
       (.C(clk),
        .CE(\FSM_return_state[3]_i_1_n_0 ),
        .D(FSM_return_state[2]),
        .Q(\FSM_return_state_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \FSM_return_state_reg[3] 
       (.C(clk),
        .CE(\FSM_return_state[3]_i_1_n_0 ),
        .D(FSM_return_state[3]),
        .Q(\FSM_return_state_reg_n_0_[3] ),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFFFFF31010101)) 
    \FSM_state[0]_i_1__0 
       (.I0(\FSM_state_reg_n_0_[3] ),
        .I1(\FSM_state_reg_n_0_[0] ),
        .I2(\FSM_state_reg_n_0_[2] ),
        .I3(\FSM_state_reg_n_0_[1] ),
        .I4(\FSM_state[0]_i_2_n_0 ),
        .I5(\FSM_state[0]_i_3_n_0 ),
        .O(FSM_state[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hFFFD)) 
    \FSM_state[0]_i_2 
       (.I0(byte_index[3]),
        .I1(byte_index[1]),
        .I2(byte_index[2]),
        .I3(byte_index[0]),
        .O(\FSM_state[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000004000000000)) 
    \FSM_state[0]_i_3 
       (.I0(\FSM_state[1]_i_3_n_0 ),
        .I1(\FSM_state_reg_n_0_[3] ),
        .I2(\FSM_state_reg_n_0_[2] ),
        .I3(\FSM_state_reg_n_0_[0] ),
        .I4(\FSM_state[3]_i_4_n_0 ),
        .I5(\FSM_return_state_reg_n_0_[0] ),
        .O(\FSM_state[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF00000002)) 
    \FSM_state[1]_i_1__0 
       (.I0(\FSM_return_state_reg_n_0_[1] ),
        .I1(\FSM_state[3]_i_4_n_0 ),
        .I2(\FSM_state_reg_n_0_[0] ),
        .I3(\FSM_state[1]_i_2_n_0 ),
        .I4(\FSM_state[1]_i_3_n_0 ),
        .I5(\tx_byte[7]_i_1_n_0 ),
        .O(FSM_state[1]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \FSM_state[1]_i_2 
       (.I0(\FSM_state_reg_n_0_[2] ),
        .I1(\FSM_state_reg_n_0_[3] ),
        .O(\FSM_state[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \FSM_state[1]_i_3 
       (.I0(timer[31]),
        .I1(timer[30]),
        .I2(timer[29]),
        .I3(timer[27]),
        .I4(timer[28]),
        .O(\FSM_state[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFE0F0)) 
    \FSM_state[2]_i_1 
       (.I0(\FSM_return_state_reg_n_0_[2] ),
        .I1(\FSM_state[3]_i_4_n_0 ),
        .I2(\FSM_state_reg_n_0_[3] ),
        .I3(\FSM_state_reg_n_0_[2] ),
        .I4(\FSM_state_reg_n_0_[0] ),
        .I5(\FSM_state[2]_i_2_n_0 ),
        .O(FSM_state[2]));
  LUT6 #(
    .INIT(64'hFFFF0F8000800F80)) 
    \FSM_state[2]_i_2 
       (.I0(byte_counter[1]),
        .I1(byte_counter[0]),
        .I2(\FSM_state_reg_n_0_[1] ),
        .I3(\FSM_state_reg_n_0_[2] ),
        .I4(\FSM_state_reg_n_0_[3] ),
        .I5(\FSM_state[1]_i_3_n_0 ),
        .O(\FSM_state[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0F5FFFFE)) 
    \FSM_state[3]_i_1 
       (.I0(\FSM_state_reg_n_0_[1] ),
        .I1(SCCB_start),
        .I2(\FSM_state_reg_n_0_[3] ),
        .I3(\FSM_state_reg_n_0_[0] ),
        .I4(\FSM_state_reg_n_0_[2] ),
        .O(\FSM_state[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFAFFFAFFFAFBFA)) 
    \FSM_state[3]_i_2 
       (.I0(\FSM_state[3]_i_3_n_0 ),
        .I1(\FSM_state_reg_n_0_[2] ),
        .I2(\FSM_state_reg_n_0_[0] ),
        .I3(\FSM_state_reg_n_0_[3] ),
        .I4(\FSM_state[3]_i_4_n_0 ),
        .I5(\FSM_return_state_reg_n_0_[3] ),
        .O(FSM_state[3]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h88B8)) 
    \FSM_state[3]_i_3 
       (.I0(\FSM_state[1]_i_3_n_0 ),
        .I1(\FSM_state_reg_n_0_[3] ),
        .I2(\FSM_state_reg_n_0_[2] ),
        .I3(\FSM_state_reg_n_0_[1] ),
        .O(\FSM_state[3]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \FSM_state[3]_i_4 
       (.I0(\FSM_state[3]_i_5_n_0 ),
        .I1(\FSM_state[3]_i_6_n_0 ),
        .I2(\FSM_state[3]_i_7_n_0 ),
        .I3(\FSM_state[3]_i_8_n_0 ),
        .I4(\FSM_state[3]_i_9_n_0 ),
        .O(\FSM_state[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \FSM_state[3]_i_5 
       (.I0(timer[22]),
        .I1(timer[21]),
        .I2(timer[23]),
        .I3(timer[19]),
        .I4(timer[18]),
        .I5(timer[20]),
        .O(\FSM_state[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \FSM_state[3]_i_6 
       (.I0(timer[4]),
        .I1(timer[3]),
        .I2(timer[5]),
        .I3(timer[1]),
        .I4(timer[0]),
        .I5(timer[2]),
        .O(\FSM_state[3]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \FSM_state[3]_i_7 
       (.I0(timer[26]),
        .I1(timer[24]),
        .I2(timer[25]),
        .O(\FSM_state[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \FSM_state[3]_i_8 
       (.I0(timer[10]),
        .I1(timer[9]),
        .I2(timer[11]),
        .I3(timer[7]),
        .I4(timer[6]),
        .I5(timer[8]),
        .O(\FSM_state[3]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \FSM_state[3]_i_9 
       (.I0(timer[16]),
        .I1(timer[15]),
        .I2(timer[17]),
        .I3(timer[13]),
        .I4(timer[12]),
        .I5(timer[14]),
        .O(\FSM_state[3]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \FSM_state_reg[0] 
       (.C(clk),
        .CE(\FSM_state[3]_i_1_n_0 ),
        .D(FSM_state[0]),
        .Q(\FSM_state_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \FSM_state_reg[1] 
       (.C(clk),
        .CE(\FSM_state[3]_i_1_n_0 ),
        .D(FSM_state[1]),
        .Q(\FSM_state_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \FSM_state_reg[2] 
       (.C(clk),
        .CE(\FSM_state[3]_i_1_n_0 ),
        .D(FSM_state[2]),
        .Q(\FSM_state_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \FSM_state_reg[3] 
       (.C(clk),
        .CE(\FSM_state[3]_i_1_n_0 ),
        .D(FSM_state[3]),
        .Q(\FSM_state_reg_n_0_[3] ),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hEAFF0A00)) 
    SIOC_oe_i_1
       (.I0(\FSM_state_reg_n_0_[1] ),
        .I1(\FSM_state_reg_n_0_[2] ),
        .I2(\FSM_state_reg_n_0_[3] ),
        .I3(\FSM_state_reg_n_0_[0] ),
        .I4(SCCB_SIOC_oe),
        .O(SIOC_oe_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    SIOC_oe_reg
       (.C(clk),
        .CE(1'b1),
        .D(SIOC_oe_i_1_n_0),
        .Q(SCCB_SIOC_oe),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFEFBFF00020B30)) 
    SIOD_oe_i_1
       (.I0(SIOD_oe_i_2_n_0),
        .I1(\FSM_state_reg_n_0_[1] ),
        .I2(\FSM_state_reg_n_0_[0] ),
        .I3(\FSM_state_reg_n_0_[3] ),
        .I4(\FSM_state_reg_n_0_[2] ),
        .I5(SCCB_SIOD_oe),
        .O(SIOD_oe_i_1_n_0));
  LUT6 #(
    .INIT(64'h1111111011111111)) 
    SIOD_oe_i_2
       (.I0(tx_byte[7]),
        .I1(\FSM_state_reg_n_0_[1] ),
        .I2(byte_index[0]),
        .I3(byte_index[2]),
        .I4(byte_index[1]),
        .I5(byte_index[3]),
        .O(SIOD_oe_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    SIOD_oe_reg
       (.C(clk),
        .CE(1'b1),
        .D(SIOD_oe_i_1_n_0),
        .Q(SCCB_SIOD_oe),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hDFFC0002)) 
    \byte_counter[0]_i_1 
       (.I0(\FSM_state_reg_n_0_[1] ),
        .I1(\FSM_state_reg_n_0_[2] ),
        .I2(\FSM_state_reg_n_0_[0] ),
        .I3(\FSM_state_reg_n_0_[3] ),
        .I4(byte_counter[0]),
        .O(\byte_counter[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF3FFFFF400000008)) 
    \byte_counter[1]_i_1 
       (.I0(byte_counter[0]),
        .I1(\FSM_state_reg_n_0_[1] ),
        .I2(\FSM_state_reg_n_0_[2] ),
        .I3(\FSM_state_reg_n_0_[0] ),
        .I4(\FSM_state_reg_n_0_[3] ),
        .I5(byte_counter[1]),
        .O(\byte_counter[1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \byte_counter_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\byte_counter[0]_i_1_n_0 ),
        .Q(byte_counter[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \byte_counter_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\byte_counter[1]_i_1_n_0 ),
        .Q(byte_counter[1]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h2)) 
    \byte_index[0]_i_1 
       (.I0(\FSM_state_reg_n_0_[2] ),
        .I1(byte_index[0]),
        .O(\byte_index[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h48)) 
    \byte_index[1]_i_1 
       (.I0(byte_index[0]),
        .I1(\FSM_state_reg_n_0_[2] ),
        .I2(byte_index[1]),
        .O(\byte_index[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h7080)) 
    \byte_index[2]_i_1 
       (.I0(byte_index[1]),
        .I1(byte_index[0]),
        .I2(\FSM_state_reg_n_0_[2] ),
        .I3(byte_index[2]),
        .O(\byte_index[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h000B)) 
    \byte_index[3]_i_1 
       (.I0(\FSM_state_reg_n_0_[1] ),
        .I1(\FSM_state_reg_n_0_[2] ),
        .I2(\FSM_state_reg_n_0_[0] ),
        .I3(\FSM_state_reg_n_0_[3] ),
        .O(\byte_index[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h7F008000)) 
    \byte_index[3]_i_2 
       (.I0(byte_index[0]),
        .I1(byte_index[1]),
        .I2(byte_index[2]),
        .I3(\FSM_state_reg_n_0_[2] ),
        .I4(byte_index[3]),
        .O(\byte_index[3]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \byte_index_reg[0] 
       (.C(clk),
        .CE(\byte_index[3]_i_1_n_0 ),
        .D(\byte_index[0]_i_1_n_0 ),
        .Q(byte_index[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \byte_index_reg[1] 
       (.C(clk),
        .CE(\byte_index[3]_i_1_n_0 ),
        .D(\byte_index[1]_i_1_n_0 ),
        .Q(byte_index[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \byte_index_reg[2] 
       (.C(clk),
        .CE(\byte_index[3]_i_1_n_0 ),
        .D(\byte_index[2]_i_1_n_0 ),
        .Q(byte_index[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \byte_index_reg[3] 
       (.C(clk),
        .CE(\byte_index[3]_i_1_n_0 ),
        .D(\byte_index[3]_i_2_n_0 ),
        .Q(byte_index[3]),
        .R(1'b0));
  FDRE \latched_address_reg[0] 
       (.C(clk),
        .CE(latched_data),
        .D(\latched_address_reg[7]_0 [0]),
        .Q(latched_address[0]),
        .R(1'b0));
  FDRE \latched_address_reg[1] 
       (.C(clk),
        .CE(latched_data),
        .D(\latched_address_reg[7]_0 [1]),
        .Q(latched_address[1]),
        .R(1'b0));
  FDRE \latched_address_reg[2] 
       (.C(clk),
        .CE(latched_data),
        .D(\latched_address_reg[7]_0 [2]),
        .Q(latched_address[2]),
        .R(1'b0));
  FDRE \latched_address_reg[3] 
       (.C(clk),
        .CE(latched_data),
        .D(\latched_address_reg[7]_0 [3]),
        .Q(latched_address[3]),
        .R(1'b0));
  FDRE \latched_address_reg[4] 
       (.C(clk),
        .CE(latched_data),
        .D(\latched_address_reg[7]_0 [4]),
        .Q(latched_address[4]),
        .R(1'b0));
  FDRE \latched_address_reg[5] 
       (.C(clk),
        .CE(latched_data),
        .D(\latched_address_reg[7]_0 [5]),
        .Q(latched_address[5]),
        .R(1'b0));
  FDRE \latched_address_reg[6] 
       (.C(clk),
        .CE(latched_data),
        .D(\latched_address_reg[7]_0 [6]),
        .Q(latched_address[6]),
        .R(1'b0));
  FDRE \latched_address_reg[7] 
       (.C(clk),
        .CE(latched_data),
        .D(\latched_address_reg[7]_0 [7]),
        .Q(latched_address[7]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h00000010)) 
    \latched_data[7]_i_1 
       (.I0(\FSM_state_reg_n_0_[0] ),
        .I1(\FSM_state_reg_n_0_[3] ),
        .I2(SCCB_start),
        .I3(\FSM_state_reg_n_0_[2] ),
        .I4(\FSM_state_reg_n_0_[1] ),
        .O(latched_data));
  FDRE \latched_data_reg[0] 
       (.C(clk),
        .CE(latched_data),
        .D(Q[0]),
        .Q(\latched_data_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \latched_data_reg[1] 
       (.C(clk),
        .CE(latched_data),
        .D(Q[1]),
        .Q(\latched_data_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \latched_data_reg[2] 
       (.C(clk),
        .CE(latched_data),
        .D(Q[2]),
        .Q(\latched_data_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \latched_data_reg[3] 
       (.C(clk),
        .CE(latched_data),
        .D(Q[3]),
        .Q(\latched_data_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \latched_data_reg[4] 
       (.C(clk),
        .CE(latched_data),
        .D(Q[4]),
        .Q(\latched_data_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \latched_data_reg[5] 
       (.C(clk),
        .CE(latched_data),
        .D(Q[5]),
        .Q(\latched_data_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \latched_data_reg[6] 
       (.C(clk),
        .CE(latched_data),
        .D(Q[6]),
        .Q(\latched_data_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \latched_data_reg[7] 
       (.C(clk),
        .CE(latched_data),
        .D(Q[7]),
        .Q(\latched_data_reg_n_0_[7] ),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFFFFD00000001)) 
    ready_i_1
       (.I0(SCCB_start),
        .I1(\FSM_state_reg_n_0_[2] ),
        .I2(\FSM_state_reg_n_0_[1] ),
        .I3(\FSM_state_reg_n_0_[3] ),
        .I4(\FSM_state_reg_n_0_[0] ),
        .I5(SCCB_ready),
        .O(ready_i_1_n_0));
  FDRE #(
    .INIT(1'b1)) 
    ready_reg
       (.C(clk),
        .CE(1'b1),
        .D(ready_i_1_n_0),
        .Q(SCCB_ready),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    sioc_INST_0
       (.I0(1'b0),
        .I1(SCCB_SIOC_oe),
        .I2(1'b0),
        .I3(1'b0),
        .I4(1'b0),
        .I5(1'b0),
        .O(sioc));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    siod_INST_0
       (.I0(1'b0),
        .I1(SCCB_SIOD_oe),
        .I2(1'b0),
        .I3(1'b0),
        .I4(1'b0),
        .I5(1'b0),
        .O(siod));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 timer1_carry
       (.CI(1'b0),
        .CO({timer1_carry_n_0,timer1_carry_n_1,timer1_carry_n_2,timer1_carry_n_3}),
        .CYINIT(timer[0]),
        .DI(timer[4:1]),
        .O(data0[4:1]),
        .S({timer1_carry_i_1_n_0,timer1_carry_i_2_n_0,timer1_carry_i_3_n_0,timer1_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 timer1_carry__0
       (.CI(timer1_carry_n_0),
        .CO({timer1_carry__0_n_0,timer1_carry__0_n_1,timer1_carry__0_n_2,timer1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(timer[8:5]),
        .O(data0[8:5]),
        .S({timer1_carry__0_i_1_n_0,timer1_carry__0_i_2_n_0,timer1_carry__0_i_3_n_0,timer1_carry__0_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__0_i_1
       (.I0(timer[8]),
        .O(timer1_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__0_i_2
       (.I0(timer[7]),
        .O(timer1_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__0_i_3
       (.I0(timer[6]),
        .O(timer1_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__0_i_4
       (.I0(timer[5]),
        .O(timer1_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 timer1_carry__1
       (.CI(timer1_carry__0_n_0),
        .CO({timer1_carry__1_n_0,timer1_carry__1_n_1,timer1_carry__1_n_2,timer1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(timer[12:9]),
        .O(data0[12:9]),
        .S({timer1_carry__1_i_1_n_0,timer1_carry__1_i_2_n_0,timer1_carry__1_i_3_n_0,timer1_carry__1_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__1_i_1
       (.I0(timer[12]),
        .O(timer1_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__1_i_2
       (.I0(timer[11]),
        .O(timer1_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__1_i_3
       (.I0(timer[10]),
        .O(timer1_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__1_i_4
       (.I0(timer[9]),
        .O(timer1_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 timer1_carry__2
       (.CI(timer1_carry__1_n_0),
        .CO({timer1_carry__2_n_0,timer1_carry__2_n_1,timer1_carry__2_n_2,timer1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(timer[16:13]),
        .O(data0[16:13]),
        .S({timer1_carry__2_i_1_n_0,timer1_carry__2_i_2_n_0,timer1_carry__2_i_3_n_0,timer1_carry__2_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__2_i_1
       (.I0(timer[16]),
        .O(timer1_carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__2_i_2
       (.I0(timer[15]),
        .O(timer1_carry__2_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__2_i_3
       (.I0(timer[14]),
        .O(timer1_carry__2_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__2_i_4
       (.I0(timer[13]),
        .O(timer1_carry__2_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 timer1_carry__3
       (.CI(timer1_carry__2_n_0),
        .CO({timer1_carry__3_n_0,timer1_carry__3_n_1,timer1_carry__3_n_2,timer1_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(timer[20:17]),
        .O(data0[20:17]),
        .S({timer1_carry__3_i_1_n_0,timer1_carry__3_i_2_n_0,timer1_carry__3_i_3_n_0,timer1_carry__3_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__3_i_1
       (.I0(timer[20]),
        .O(timer1_carry__3_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__3_i_2
       (.I0(timer[19]),
        .O(timer1_carry__3_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__3_i_3
       (.I0(timer[18]),
        .O(timer1_carry__3_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__3_i_4
       (.I0(timer[17]),
        .O(timer1_carry__3_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 timer1_carry__4
       (.CI(timer1_carry__3_n_0),
        .CO({timer1_carry__4_n_0,timer1_carry__4_n_1,timer1_carry__4_n_2,timer1_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(timer[24:21]),
        .O(data0[24:21]),
        .S({timer1_carry__4_i_1_n_0,timer1_carry__4_i_2_n_0,timer1_carry__4_i_3_n_0,timer1_carry__4_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__4_i_1
       (.I0(timer[24]),
        .O(timer1_carry__4_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__4_i_2
       (.I0(timer[23]),
        .O(timer1_carry__4_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__4_i_3
       (.I0(timer[22]),
        .O(timer1_carry__4_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__4_i_4
       (.I0(timer[21]),
        .O(timer1_carry__4_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 timer1_carry__5
       (.CI(timer1_carry__4_n_0),
        .CO({timer1_carry__5_n_0,timer1_carry__5_n_1,timer1_carry__5_n_2,timer1_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(timer[28:25]),
        .O(data0[28:25]),
        .S({timer1_carry__5_i_1_n_0,timer1_carry__5_i_2_n_0,timer1_carry__5_i_3_n_0,timer1_carry__5_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__5_i_1
       (.I0(timer[28]),
        .O(timer1_carry__5_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__5_i_2
       (.I0(timer[27]),
        .O(timer1_carry__5_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__5_i_3
       (.I0(timer[26]),
        .O(timer1_carry__5_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__5_i_4
       (.I0(timer[25]),
        .O(timer1_carry__5_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 timer1_carry__6
       (.CI(timer1_carry__5_n_0),
        .CO({NLW_timer1_carry__6_CO_UNCONNECTED[3:2],timer1_carry__6_n_2,timer1_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,timer[30:29]}),
        .O({NLW_timer1_carry__6_O_UNCONNECTED[3],data0[31:29]}),
        .S({1'b0,timer1_carry__6_i_1_n_0,timer1_carry__6_i_2_n_0,timer1_carry__6_i_3_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__6_i_1
       (.I0(timer[31]),
        .O(timer1_carry__6_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__6_i_2
       (.I0(timer[30]),
        .O(timer1_carry__6_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry__6_i_3
       (.I0(timer[29]),
        .O(timer1_carry__6_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry_i_1
       (.I0(timer[4]),
        .O(timer1_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry_i_2
       (.I0(timer[3]),
        .O(timer1_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry_i_3
       (.I0(timer[2]),
        .O(timer1_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    timer1_carry_i_4
       (.I0(timer[1]),
        .O(timer1_carry_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    \timer[0]_i_1__0 
       (.I0(timer[0]),
        .O(\timer[0]_i_1__0_n_0 ));
  LUT4 #(
    .INIT(16'h1FDC)) 
    \timer[10]_i_1 
       (.I0(\FSM_state_reg_n_0_[1] ),
        .I1(\FSM_state_reg_n_0_[0] ),
        .I2(\FSM_state_reg_n_0_[2] ),
        .I3(\FSM_state_reg_n_0_[3] ),
        .O(\timer[10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \timer[10]_i_10 
       (.I0(timer[17]),
        .I1(timer[24]),
        .I2(timer[27]),
        .I3(timer[19]),
        .I4(timer[16]),
        .O(\timer[10]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h8F80808000000000)) 
    \timer[10]_i_2 
       (.I0(\timer[10]_i_3_n_0 ),
        .I1(data0[10]),
        .I2(\FSM_state_reg_n_0_[2] ),
        .I3(\FSM_state_reg_n_0_[1] ),
        .I4(\FSM_state_reg_n_0_[0] ),
        .I5(\FSM_state_reg_n_0_[3] ),
        .O(p_1_in[10]));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \timer[10]_i_3 
       (.I0(\timer[10]_i_4_n_0 ),
        .I1(timer[14]),
        .I2(timer[15]),
        .I3(\timer[10]_i_5_n_0 ),
        .I4(\timer[10]_i_6_n_0 ),
        .O(\timer[10]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \timer[10]_i_4 
       (.I0(\timer[10]_i_7_n_0 ),
        .I1(timer[5]),
        .I2(timer[4]),
        .I3(timer[3]),
        .I4(timer[2]),
        .O(\timer[10]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \timer[10]_i_5 
       (.I0(timer[25]),
        .I1(timer[22]),
        .I2(\timer[10]_i_8_n_0 ),
        .I3(timer[26]),
        .I4(\timer[10]_i_9_n_0 ),
        .I5(\timer[10]_i_10_n_0 ),
        .O(\timer[10]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \timer[10]_i_6 
       (.I0(timer[6]),
        .I1(timer[7]),
        .I2(timer[8]),
        .I3(timer[9]),
        .O(\timer[10]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \timer[10]_i_7 
       (.I0(timer[13]),
        .I1(timer[12]),
        .I2(timer[11]),
        .I3(timer[10]),
        .I4(timer[0]),
        .I5(timer[1]),
        .O(\timer[10]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \timer[10]_i_8 
       (.I0(timer[30]),
        .I1(timer[31]),
        .I2(timer[29]),
        .I3(timer[28]),
        .O(\timer[10]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \timer[10]_i_9 
       (.I0(timer[21]),
        .I1(timer[18]),
        .I2(timer[23]),
        .I3(timer[20]),
        .O(\timer[10]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h0F0FFFFF08FF0FFF)) 
    \timer[1]_i_1 
       (.I0(\timer[10]_i_3_n_0 ),
        .I1(data0[1]),
        .I2(\FSM_state_reg_n_0_[0] ),
        .I3(\FSM_state_reg_n_0_[2] ),
        .I4(\FSM_state_reg_n_0_[3] ),
        .I5(\FSM_state_reg_n_0_[1] ),
        .O(p_1_in[1]));
  LUT6 #(
    .INIT(64'h00FF000000800000)) 
    \timer[2]_i_1 
       (.I0(\timer[10]_i_3_n_0 ),
        .I1(\FSM_state_reg_n_0_[3] ),
        .I2(data0[2]),
        .I3(\FSM_state_reg_n_0_[1] ),
        .I4(\FSM_state_reg_n_0_[2] ),
        .I5(\FSM_state_reg_n_0_[0] ),
        .O(p_1_in[2]));
  LUT5 #(
    .INIT(32'h0FBA1FBA)) 
    \timer[31]_i_1 
       (.I0(\FSM_state_reg_n_0_[0] ),
        .I1(\FSM_state_reg_n_0_[1] ),
        .I2(\FSM_state_reg_n_0_[2] ),
        .I3(\FSM_state_reg_n_0_[3] ),
        .I4(\timer[10]_i_3_n_0 ),
        .O(\timer[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0F0FFFFF08FF0FFF)) 
    \timer[3]_i_1 
       (.I0(\timer[10]_i_3_n_0 ),
        .I1(data0[3]),
        .I2(\FSM_state_reg_n_0_[0] ),
        .I3(\FSM_state_reg_n_0_[2] ),
        .I4(\FSM_state_reg_n_0_[3] ),
        .I5(\FSM_state_reg_n_0_[1] ),
        .O(p_1_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h8FFF)) 
    \timer[4]_i_1 
       (.I0(\timer[10]_i_3_n_0 ),
        .I1(data0[4]),
        .I2(\FSM_state_reg_n_0_[3] ),
        .I3(\FSM_state_reg_n_0_[2] ),
        .O(p_1_in[4]));
  LUT6 #(
    .INIT(64'h08F8FFFF0FFFFFFF)) 
    \timer[5]_i_1 
       (.I0(\timer[10]_i_3_n_0 ),
        .I1(data0[5]),
        .I2(\FSM_state_reg_n_0_[1] ),
        .I3(\FSM_state_reg_n_0_[0] ),
        .I4(\FSM_state_reg_n_0_[3] ),
        .I5(\FSM_state_reg_n_0_[2] ),
        .O(p_1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h8FFF)) 
    \timer[6]_i_1 
       (.I0(\timer[10]_i_3_n_0 ),
        .I1(data0[6]),
        .I2(\FSM_state_reg_n_0_[3] ),
        .I3(\FSM_state_reg_n_0_[2] ),
        .O(p_1_in[6]));
  LUT4 #(
    .INIT(16'h8FFF)) 
    \timer[7]_i_1 
       (.I0(\timer[10]_i_3_n_0 ),
        .I1(data0[7]),
        .I2(\FSM_state_reg_n_0_[3] ),
        .I3(\FSM_state_reg_n_0_[2] ),
        .O(p_1_in[7]));
  LUT6 #(
    .INIT(64'hA0A0A0A0EA00AA00)) 
    \timer[8]_i_1 
       (.I0(\FSM_state_reg_n_0_[0] ),
        .I1(\timer[10]_i_3_n_0 ),
        .I2(\FSM_state_reg_n_0_[3] ),
        .I3(\FSM_state_reg_n_0_[2] ),
        .I4(data0[8]),
        .I5(\FSM_state_reg_n_0_[1] ),
        .O(p_1_in[8]));
  LUT6 #(
    .INIT(64'h8F80808000000000)) 
    \timer[9]_i_1 
       (.I0(\timer[10]_i_3_n_0 ),
        .I1(data0[9]),
        .I2(\FSM_state_reg_n_0_[2] ),
        .I3(\FSM_state_reg_n_0_[1] ),
        .I4(\FSM_state_reg_n_0_[0] ),
        .I5(\FSM_state_reg_n_0_[3] ),
        .O(p_1_in[9]));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[0] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(\timer[0]_i_1__0_n_0 ),
        .Q(timer[0]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[10] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(p_1_in[10]),
        .Q(timer[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[11] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[11]),
        .Q(timer[11]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[12] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[12]),
        .Q(timer[12]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[13] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[13]),
        .Q(timer[13]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[14] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[14]),
        .Q(timer[14]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[15] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[15]),
        .Q(timer[15]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[16] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[16]),
        .Q(timer[16]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[17] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[17]),
        .Q(timer[17]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[18] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[18]),
        .Q(timer[18]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[19] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[19]),
        .Q(timer[19]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[1] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(p_1_in[1]),
        .Q(timer[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[20] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[20]),
        .Q(timer[20]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[21] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[21]),
        .Q(timer[21]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[22] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[22]),
        .Q(timer[22]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[23] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[23]),
        .Q(timer[23]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[24] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[24]),
        .Q(timer[24]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[25] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[25]),
        .Q(timer[25]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[26] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[26]),
        .Q(timer[26]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[27] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[27]),
        .Q(timer[27]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[28] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[28]),
        .Q(timer[28]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[29] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[29]),
        .Q(timer[29]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[2] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(p_1_in[2]),
        .Q(timer[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[30] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[30]),
        .Q(timer[30]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[31] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(data0[31]),
        .Q(timer[31]),
        .R(\timer[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[3] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(p_1_in[3]),
        .Q(timer[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[4] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(p_1_in[4]),
        .Q(timer[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[5] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(p_1_in[5]),
        .Q(timer[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[6] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(p_1_in[6]),
        .Q(timer[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[7] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(p_1_in[7]),
        .Q(timer[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[8] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(p_1_in[8]),
        .Q(timer[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \timer_reg[9] 
       (.C(clk),
        .CE(\timer[10]_i_1_n_0 ),
        .D(p_1_in[9]),
        .Q(timer[9]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h0A0C0A00)) 
    \tx_byte[0]_i_1 
       (.I0(\latched_data_reg_n_0_[0] ),
        .I1(latched_address[0]),
        .I2(\FSM_state_reg_n_0_[2] ),
        .I3(byte_counter[1]),
        .I4(byte_counter[0]),
        .O(\tx_byte[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hCACFCAC0CACFCACF)) 
    \tx_byte[1]_i_1 
       (.I0(\latched_data_reg_n_0_[1] ),
        .I1(tx_byte[0]),
        .I2(\FSM_state_reg_n_0_[2] ),
        .I3(byte_counter[1]),
        .I4(latched_address[1]),
        .I5(byte_counter[0]),
        .O(\tx_byte[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEC200000EC20)) 
    \tx_byte[2]_i_1 
       (.I0(byte_counter[0]),
        .I1(byte_counter[1]),
        .I2(latched_address[2]),
        .I3(\latched_data_reg_n_0_[2] ),
        .I4(\FSM_state_reg_n_0_[2] ),
        .I5(tx_byte[1]),
        .O(\tx_byte[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEC200000EC20)) 
    \tx_byte[3]_i_1 
       (.I0(byte_counter[0]),
        .I1(byte_counter[1]),
        .I2(latched_address[3]),
        .I3(\latched_data_reg_n_0_[3] ),
        .I4(\FSM_state_reg_n_0_[2] ),
        .I5(tx_byte[2]),
        .O(\tx_byte[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEC200000EC20)) 
    \tx_byte[4]_i_1 
       (.I0(byte_counter[0]),
        .I1(byte_counter[1]),
        .I2(latched_address[4]),
        .I3(\latched_data_reg_n_0_[4] ),
        .I4(\FSM_state_reg_n_0_[2] ),
        .I5(tx_byte[3]),
        .O(\tx_byte[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEC200000EC20)) 
    \tx_byte[5]_i_1 
       (.I0(byte_counter[0]),
        .I1(byte_counter[1]),
        .I2(latched_address[5]),
        .I3(\latched_data_reg_n_0_[5] ),
        .I4(\FSM_state_reg_n_0_[2] ),
        .I5(tx_byte[4]),
        .O(\tx_byte[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hCACFCAC0CACFCACF)) 
    \tx_byte[6]_i_1 
       (.I0(\latched_data_reg_n_0_[6] ),
        .I1(tx_byte[5]),
        .I2(\FSM_state_reg_n_0_[2] ),
        .I3(byte_counter[1]),
        .I4(latched_address[6]),
        .I5(byte_counter[0]),
        .O(\tx_byte[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \tx_byte[7]_i_1 
       (.I0(\FSM_state_reg_n_0_[1] ),
        .I1(\FSM_state_reg_n_0_[3] ),
        .I2(\FSM_state_reg_n_0_[0] ),
        .O(\tx_byte[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEC200000EC20)) 
    \tx_byte[7]_i_2 
       (.I0(byte_counter[0]),
        .I1(byte_counter[1]),
        .I2(latched_address[7]),
        .I3(\latched_data_reg_n_0_[7] ),
        .I4(\FSM_state_reg_n_0_[2] ),
        .I5(tx_byte[6]),
        .O(\tx_byte[7]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tx_byte_reg[0] 
       (.C(clk),
        .CE(\tx_byte[7]_i_1_n_0 ),
        .D(\tx_byte[0]_i_1_n_0 ),
        .Q(tx_byte[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_byte_reg[1] 
       (.C(clk),
        .CE(\tx_byte[7]_i_1_n_0 ),
        .D(\tx_byte[1]_i_1_n_0 ),
        .Q(tx_byte[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_byte_reg[2] 
       (.C(clk),
        .CE(\tx_byte[7]_i_1_n_0 ),
        .D(\tx_byte[2]_i_1_n_0 ),
        .Q(tx_byte[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_byte_reg[3] 
       (.C(clk),
        .CE(\tx_byte[7]_i_1_n_0 ),
        .D(\tx_byte[3]_i_1_n_0 ),
        .Q(tx_byte[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_byte_reg[4] 
       (.C(clk),
        .CE(\tx_byte[7]_i_1_n_0 ),
        .D(\tx_byte[4]_i_1_n_0 ),
        .Q(tx_byte[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_byte_reg[5] 
       (.C(clk),
        .CE(\tx_byte[7]_i_1_n_0 ),
        .D(\tx_byte[5]_i_1_n_0 ),
        .Q(tx_byte[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_byte_reg[6] 
       (.C(clk),
        .CE(\tx_byte[7]_i_1_n_0 ),
        .D(\tx_byte[6]_i_1_n_0 ),
        .Q(tx_byte[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_byte_reg[7] 
       (.C(clk),
        .CE(\tx_byte[7]_i_1_n_0 ),
        .D(\tx_byte[7]_i_2_n_0 ),
        .Q(tx_byte[7]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "camera_configure" *) 
module ov7670_top_camera_configure_0_0_camera_configure
   (sioc,
    siod,
    done,
    clk,
    reset);
  output sioc;
  output siod;
  output done;
  input clk;
  input reset;

  wire [1:0]FSM_state;
  wire [7:0]SCCB_addr;
  wire [7:0]SCCB_data;
  wire SCCB_ready;
  wire SCCB_start;
  wire clk;
  wire config_1_n_10;
  wire config_1_n_11;
  wire config_1_n_12;
  wire config_1_n_13;
  wire config_1_n_14;
  wire config_1_n_15;
  wire config_1_n_16;
  wire config_1_n_17;
  wire config_1_n_18;
  wire config_1_n_19;
  wire config_1_n_20;
  wire config_1_n_21;
  wire config_1_n_4;
  wire config_1_n_5;
  wire config_1_n_6;
  wire config_1_n_7;
  wire config_1_n_8;
  wire config_1_n_9;
  wire done;
  wire reset;
  wire rom1_n_0;
  wire rom1_n_1;
  wire rom1_n_2;
  wire rom1_n_24;
  wire rom1_n_25;
  wire rom1_n_3;
  wire rom1_n_4;
  wire rom1_n_5;
  wire rom1_n_6;
  wire rom1_n_7;
  wire [15:0]rom_dout;
  wire sioc;
  wire siod;

  ov7670_top_camera_configure_0_0_SCCB_interface SCCB1
       (.Q(SCCB_data),
        .SCCB_ready(SCCB_ready),
        .SCCB_start(SCCB_start),
        .clk(clk),
        .\latched_address_reg[7]_0 (SCCB_addr),
        .sioc(sioc),
        .siod(siod));
  ov7670_top_camera_configure_0_0_OV7670_config config_1
       (.E(rom1_n_7),
        .FSM_state(FSM_state),
        .\FSM_state_reg[0]_0 (config_1_n_20),
        .\FSM_state_reg[0]_1 (rom1_n_0),
        .\FSM_state_reg[1]_0 (rom1_n_2),
        .Q(SCCB_addr),
        .\SCCB_interface_data_reg[7]_0 (SCCB_data),
        .SCCB_ready(SCCB_ready),
        .SCCB_start(SCCB_start),
        .clk(clk),
        .done(done),
        .reset(reset),
        .\rom_addr_reg[0]_0 (config_1_n_11),
        .\rom_addr_reg[0]_1 (config_1_n_12),
        .\rom_addr_reg[0]_2 (config_1_n_17),
        .\rom_addr_reg[0]_3 (config_1_n_18),
        .\rom_addr_reg[0]_4 (rom1_n_25),
        .\rom_addr_reg[1]_0 (config_1_n_7),
        .\rom_addr_reg[2]_0 (config_1_n_4),
        .\rom_addr_reg[2]_1 (config_1_n_14),
        .\rom_addr_reg[2]_2 (config_1_n_16),
        .\rom_addr_reg[3]_0 (config_1_n_5),
        .\rom_addr_reg[3]_1 (config_1_n_6),
        .\rom_addr_reg[3]_2 (config_1_n_8),
        .\rom_addr_reg[3]_3 (config_1_n_9),
        .\rom_addr_reg[3]_4 (config_1_n_10),
        .\rom_addr_reg[3]_5 (config_1_n_13),
        .\rom_addr_reg[3]_6 (config_1_n_15),
        .\rom_addr_reg[3]_7 (config_1_n_19),
        .\rom_addr_reg[5]_0 (config_1_n_21),
        .rom_dout(rom_dout),
        .\timer_reg[0]_0 (rom1_n_5),
        .\timer_reg[0]_1 (rom1_n_6),
        .\timer_reg[31]_0 (rom1_n_4),
        .\timer_reg[31]_1 (rom1_n_3),
        .\timer_reg[6]_0 (rom1_n_24),
        .\timer_reg[6]_1 (rom1_n_1));
  ov7670_top_camera_configure_0_0_OV7670_config_rom rom1
       (.E(rom1_n_7),
        .FSM_state(FSM_state),
        .\FSM_state_reg[0] (rom1_n_6),
        .\SCCB_interface_data_reg[0] (config_1_n_20),
        .SCCB_ready(SCCB_ready),
        .clk(clk),
        .\dout_reg[0]_0 (rom1_n_5),
        .\dout_reg[0]_1 (rom1_n_24),
        .\dout_reg[0]_2 (config_1_n_4),
        .\dout_reg[10]_0 (config_1_n_15),
        .\dout_reg[11]_0 (config_1_n_7),
        .\dout_reg[12]_0 (config_1_n_10),
        .\dout_reg[13]_0 (config_1_n_17),
        .\dout_reg[14]_0 (config_1_n_18),
        .\dout_reg[15]_0 (config_1_n_21),
        .\dout_reg[15]_1 (config_1_n_19),
        .\dout_reg[1]_0 (rom1_n_4),
        .\dout_reg[1]_1 (rom1_n_25),
        .\dout_reg[1]_2 (config_1_n_14),
        .\dout_reg[2]_0 (config_1_n_12),
        .\dout_reg[3]_0 (config_1_n_16),
        .\dout_reg[4]_0 (config_1_n_6),
        .\dout_reg[5]_0 (config_1_n_8),
        .\dout_reg[6]_0 (config_1_n_11),
        .\dout_reg[7]_0 (config_1_n_13),
        .\dout_reg[8]_0 (config_1_n_9),
        .\dout_reg[9]_0 (rom1_n_1),
        .\dout_reg[9]_1 (config_1_n_5),
        .ready_reg(rom1_n_2),
        .ready_reg_0(rom1_n_3),
        .reset(reset),
        .reset_0(rom1_n_0),
        .rom_dout(rom_dout));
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
