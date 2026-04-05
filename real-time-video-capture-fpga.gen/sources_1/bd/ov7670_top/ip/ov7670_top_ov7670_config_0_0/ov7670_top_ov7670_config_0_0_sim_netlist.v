// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Sun Apr  5 13:14:26 2026
// Host        : iHC-ITUHQ5107 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/usEr/Desktop/real-time-video-capture-fpga/real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ip/ov7670_top_ov7670_config_0_0/ov7670_top_ov7670_config_0_0_sim_netlist.v
// Design      : ov7670_top_ov7670_config_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "ov7670_top_ov7670_config_0_0,ov7670_config,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "ov7670_config,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module ov7670_top_ov7670_config_0_0
   (clk,
    reset,
    sioc,
    siod,
    config_done);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input reset;
  output sioc;
  inout siod;
  output config_done;

  wire clk;
  wire config_done;
  wire reset;
  wire sioc;
  wire siod;

  ov7670_top_ov7670_config_0_0_ov7670_config inst
       (.clk(clk),
        .config_done(config_done),
        .reset(reset),
        .sioc(sioc),
        .siod(siod));
endmodule

(* ORIG_REF_NAME = "ov7670_config" *) 
module ov7670_top_ov7670_config_0_0_ov7670_config
   (siod,
    sioc,
    config_done,
    reset,
    clk);
  output siod;
  output sioc;
  output config_done;
  input reset;
  input clk;

  wire clk;
  wire config_done;
  wire my_master_n_10;
  wire my_master_n_11;
  wire my_master_n_12;
  wire my_master_n_13;
  wire my_master_n_14;
  wire my_master_n_15;
  wire my_master_n_16;
  wire my_master_n_17;
  wire my_master_n_18;
  wire my_master_n_19;
  wire my_master_n_2;
  wire my_master_n_20;
  wire my_master_n_4;
  wire my_master_n_5;
  wire my_master_n_6;
  wire my_master_n_7;
  wire my_master_n_8;
  wire my_master_n_9;
  wire reset;
  wire [0:0]rom_addr;
  wire sccb_ready;
  wire sccb_start;
  wire sioc;
  wire siod;
  wire [1:1]state__0;

  ov7670_top_ov7670_config_0_0_ov7670_config_master my_master
       (.D(my_master_n_2),
        .\FSM_sequential_state_reg[1] (my_master_n_5),
        .Q(rom_addr),
        .clk(clk),
        .config_done(config_done),
        .reset(reset),
        .\rom_addr_reg[0]_0 (my_master_n_13),
        .\rom_addr_reg[0]_1 (my_master_n_14),
        .\rom_addr_reg[0]_2 (my_master_n_15),
        .\rom_addr_reg[1]_0 (my_master_n_7),
        .\rom_addr_reg[1]_1 (my_master_n_8),
        .\rom_addr_reg[1]_2 (my_master_n_9),
        .\rom_addr_reg[1]_3 (my_master_n_11),
        .\rom_addr_reg[1]_4 (my_master_n_12),
        .\rom_addr_reg[1]_5 (my_master_n_16),
        .\rom_addr_reg[2]_0 (my_master_n_6),
        .\rom_addr_reg[2]_1 (my_master_n_18),
        .\rom_addr_reg[2]_2 (my_master_n_19),
        .\rom_addr_reg[3]_0 (my_master_n_10),
        .\rom_addr_reg[3]_1 (my_master_n_17),
        .\rom_addr_reg[5]_0 (my_master_n_4),
        .\rom_addr_reg[6]_0 (my_master_n_20),
        .sccb_ready(sccb_ready),
        .sccb_start(sccb_start),
        .state__0(state__0));
  ov7670_top_ov7670_config_0_0_sccb_controller my_sccb
       (.D(my_master_n_2),
        .\FSM_sequential_state_reg[1]_0 (state__0),
        .Q(rom_addr),
        .\addr_shift_reg[1]_0 (my_master_n_16),
        .\addr_shift_reg[2]_0 (my_master_n_8),
        .\addr_shift_reg[2]_1 (my_master_n_20),
        .\addr_shift_reg[3]_0 (my_master_n_7),
        .\addr_shift_reg[4]_0 (my_master_n_13),
        .\addr_shift_reg[5]_0 (my_master_n_18),
        .\addr_shift_reg[6]_0 (my_master_n_15),
        .\addr_shift_reg[7]_0 (my_master_n_17),
        .clk(clk),
        .\data_shift_reg[0]_0 (my_master_n_5),
        .\data_shift_reg[1]_0 (my_master_n_9),
        .\data_shift_reg[2]_0 (my_master_n_14),
        .\data_shift_reg[3]_0 (my_master_n_10),
        .\data_shift_reg[4]_0 (my_master_n_19),
        .\data_shift_reg[5]_0 (my_master_n_11),
        .\data_shift_reg[6]_0 (my_master_n_4),
        .\data_shift_reg[6]_1 (my_master_n_6),
        .\data_shift_reg[7]_0 (my_master_n_12),
        .reset(reset),
        .sccb_ready(sccb_ready),
        .sccb_start(sccb_start),
        .sioc(sioc),
        .siod(siod));
endmodule

(* ORIG_REF_NAME = "ov7670_config_master" *) 
module ov7670_top_ov7670_config_0_0_ov7670_config_master
   (sccb_start,
    config_done,
    D,
    Q,
    \rom_addr_reg[5]_0 ,
    \FSM_sequential_state_reg[1] ,
    \rom_addr_reg[2]_0 ,
    \rom_addr_reg[1]_0 ,
    \rom_addr_reg[1]_1 ,
    \rom_addr_reg[1]_2 ,
    \rom_addr_reg[3]_0 ,
    \rom_addr_reg[1]_3 ,
    \rom_addr_reg[1]_4 ,
    \rom_addr_reg[0]_0 ,
    \rom_addr_reg[0]_1 ,
    \rom_addr_reg[0]_2 ,
    \rom_addr_reg[1]_5 ,
    \rom_addr_reg[3]_1 ,
    \rom_addr_reg[2]_1 ,
    \rom_addr_reg[2]_2 ,
    \rom_addr_reg[6]_0 ,
    clk,
    reset,
    state__0,
    sccb_ready);
  output sccb_start;
  output config_done;
  output [0:0]D;
  output [0:0]Q;
  output \rom_addr_reg[5]_0 ;
  output [0:0]\FSM_sequential_state_reg[1] ;
  output \rom_addr_reg[2]_0 ;
  output \rom_addr_reg[1]_0 ;
  output \rom_addr_reg[1]_1 ;
  output \rom_addr_reg[1]_2 ;
  output \rom_addr_reg[3]_0 ;
  output \rom_addr_reg[1]_3 ;
  output \rom_addr_reg[1]_4 ;
  output \rom_addr_reg[0]_0 ;
  output \rom_addr_reg[0]_1 ;
  output \rom_addr_reg[0]_2 ;
  output \rom_addr_reg[1]_5 ;
  output \rom_addr_reg[3]_1 ;
  output \rom_addr_reg[2]_1 ;
  output \rom_addr_reg[2]_2 ;
  output \rom_addr_reg[6]_0 ;
  input clk;
  input reset;
  input [0:0]state__0;
  input sccb_ready;

  wire [0:0]D;
  wire \FSM_onehot_state[0]_i_1_n_0 ;
  wire \FSM_onehot_state[3]_i_1_n_0 ;
  wire \FSM_onehot_state[3]_i_2_n_0 ;
  wire \FSM_onehot_state[3]_i_3_n_0 ;
  wire \FSM_onehot_state[3]_i_5_n_0 ;
  wire \FSM_onehot_state[3]_i_6_n_0 ;
  wire \FSM_onehot_state[3]_i_7_n_0 ;
  wire \FSM_onehot_state_reg_n_0_[0] ;
  wire \FSM_onehot_state_reg_n_0_[1] ;
  wire \FSM_onehot_state_reg_n_0_[2] ;
  wire \FSM_onehot_state_reg_n_0_[3] ;
  wire [0:0]\FSM_sequential_state_reg[1] ;
  wire [0:0]Q;
  wire clk;
  wire config_done;
  wire delay_cnt;
  wire delay_cnt0_carry__0_n_0;
  wire delay_cnt0_carry__0_n_1;
  wire delay_cnt0_carry__0_n_2;
  wire delay_cnt0_carry__0_n_3;
  wire delay_cnt0_carry__1_n_0;
  wire delay_cnt0_carry__1_n_1;
  wire delay_cnt0_carry__1_n_2;
  wire delay_cnt0_carry__1_n_3;
  wire delay_cnt0_carry__2_n_0;
  wire delay_cnt0_carry__2_n_1;
  wire delay_cnt0_carry__2_n_2;
  wire delay_cnt0_carry__2_n_3;
  wire delay_cnt0_carry__3_n_2;
  wire delay_cnt0_carry__3_n_3;
  wire delay_cnt0_carry_n_0;
  wire delay_cnt0_carry_n_1;
  wire delay_cnt0_carry_n_2;
  wire delay_cnt0_carry_n_3;
  wire \delay_cnt[0]_i_1_n_0 ;
  wire \delay_cnt[10]_i_1_n_0 ;
  wire \delay_cnt[11]_i_1_n_0 ;
  wire \delay_cnt[12]_i_1_n_0 ;
  wire \delay_cnt[13]_i_1_n_0 ;
  wire \delay_cnt[14]_i_1_n_0 ;
  wire \delay_cnt[15]_i_1_n_0 ;
  wire \delay_cnt[16]_i_1_n_0 ;
  wire \delay_cnt[17]_i_1_n_0 ;
  wire \delay_cnt[18]_i_1_n_0 ;
  wire \delay_cnt[19]_i_2_n_0 ;
  wire \delay_cnt[1]_i_1_n_0 ;
  wire \delay_cnt[2]_i_1_n_0 ;
  wire \delay_cnt[3]_i_1_n_0 ;
  wire \delay_cnt[4]_i_1_n_0 ;
  wire \delay_cnt[5]_i_1_n_0 ;
  wire \delay_cnt[6]_i_1_n_0 ;
  wire \delay_cnt[7]_i_1_n_0 ;
  wire \delay_cnt[8]_i_1_n_0 ;
  wire \delay_cnt[9]_i_1_n_0 ;
  wire \delay_cnt_reg_n_0_[0] ;
  wire \delay_cnt_reg_n_0_[10] ;
  wire \delay_cnt_reg_n_0_[11] ;
  wire \delay_cnt_reg_n_0_[12] ;
  wire \delay_cnt_reg_n_0_[13] ;
  wire \delay_cnt_reg_n_0_[14] ;
  wire \delay_cnt_reg_n_0_[15] ;
  wire \delay_cnt_reg_n_0_[16] ;
  wire \delay_cnt_reg_n_0_[17] ;
  wire \delay_cnt_reg_n_0_[18] ;
  wire \delay_cnt_reg_n_0_[19] ;
  wire \delay_cnt_reg_n_0_[1] ;
  wire \delay_cnt_reg_n_0_[2] ;
  wire \delay_cnt_reg_n_0_[3] ;
  wire \delay_cnt_reg_n_0_[4] ;
  wire \delay_cnt_reg_n_0_[5] ;
  wire \delay_cnt_reg_n_0_[6] ;
  wire \delay_cnt_reg_n_0_[7] ;
  wire \delay_cnt_reg_n_0_[8] ;
  wire \delay_cnt_reg_n_0_[9] ;
  wire done_i_1_n_0;
  wire [19:1]in5;
  wire [7:1]p_0_in;
  wire reset;
  wire [7:1]rom_addr;
  wire \rom_addr[0]_i_1_n_0 ;
  wire \rom_addr[7]_i_1_n_0 ;
  wire \rom_addr[7]_i_3_n_0 ;
  wire \rom_addr[7]_i_4_n_0 ;
  wire \rom_addr_reg[0]_0 ;
  wire \rom_addr_reg[0]_1 ;
  wire \rom_addr_reg[0]_2 ;
  wire \rom_addr_reg[1]_0 ;
  wire \rom_addr_reg[1]_1 ;
  wire \rom_addr_reg[1]_2 ;
  wire \rom_addr_reg[1]_3 ;
  wire \rom_addr_reg[1]_4 ;
  wire \rom_addr_reg[1]_5 ;
  wire \rom_addr_reg[2]_0 ;
  wire \rom_addr_reg[2]_1 ;
  wire \rom_addr_reg[2]_2 ;
  wire \rom_addr_reg[3]_0 ;
  wire \rom_addr_reg[3]_1 ;
  wire \rom_addr_reg[5]_0 ;
  wire \rom_addr_reg[6]_0 ;
  wire sccb_ready;
  wire sccb_start;
  wire sccb_start_i_1_n_0;
  wire [0:0]state__0;
  wire [3:2]NLW_delay_cnt0_carry__3_CO_UNCONNECTED;
  wire [3:3]NLW_delay_cnt0_carry__3_O_UNCONNECTED;

  LUT6 #(
    .INIT(64'hAAAAAAAA8AAAAAAA)) 
    \FSM_onehot_state[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[2] ),
        .I1(\rom_addr_reg[5]_0 ),
        .I2(rom_addr[2]),
        .I3(rom_addr[3]),
        .I4(Q),
        .I5(rom_addr[1]),
        .O(\FSM_onehot_state[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF080)) 
    \FSM_onehot_state[3]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(\FSM_onehot_state[3]_i_3_n_0 ),
        .I2(sccb_ready),
        .I3(\FSM_onehot_state_reg_n_0_[2] ),
        .I4(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\FSM_onehot_state[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000400000000000)) 
    \FSM_onehot_state[3]_i_2 
       (.I0(rom_addr[1]),
        .I1(Q),
        .I2(rom_addr[3]),
        .I3(rom_addr[2]),
        .I4(\rom_addr_reg[5]_0 ),
        .I5(\FSM_onehot_state_reg_n_0_[2] ),
        .O(\FSM_onehot_state[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h0000FF8A)) 
    \FSM_onehot_state[3]_i_3 
       (.I0(\delay_cnt_reg_n_0_[14] ),
        .I1(\FSM_onehot_state[3]_i_5_n_0 ),
        .I2(\FSM_onehot_state[3]_i_6_n_0 ),
        .I3(\delay_cnt_reg_n_0_[15] ),
        .I4(\FSM_onehot_state[3]_i_7_n_0 ),
        .O(\FSM_onehot_state[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_onehot_state[3]_i_4 
       (.I0(rom_addr[5]),
        .I1(rom_addr[4]),
        .I2(rom_addr[7]),
        .I3(rom_addr[6]),
        .O(\rom_addr_reg[5]_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_onehot_state[3]_i_5 
       (.I0(\delay_cnt_reg_n_0_[11] ),
        .I1(\delay_cnt_reg_n_0_[12] ),
        .I2(\delay_cnt_reg_n_0_[10] ),
        .I3(\delay_cnt_reg_n_0_[13] ),
        .O(\FSM_onehot_state[3]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h5557)) 
    \FSM_onehot_state[3]_i_6 
       (.I0(\delay_cnt_reg_n_0_[9] ),
        .I1(\delay_cnt_reg_n_0_[7] ),
        .I2(\delay_cnt_reg_n_0_[6] ),
        .I3(\delay_cnt_reg_n_0_[8] ),
        .O(\FSM_onehot_state[3]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \FSM_onehot_state[3]_i_7 
       (.I0(\delay_cnt_reg_n_0_[17] ),
        .I1(\delay_cnt_reg_n_0_[18] ),
        .I2(\delay_cnt_reg_n_0_[16] ),
        .I3(\delay_cnt_reg_n_0_[19] ),
        .O(\FSM_onehot_state[3]_i_7_n_0 ));
  (* FSM_ENCODED_STATES = "START:0010,WAIT:0100,IDLE:0001,DONE:1000" *) 
  FDPE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(clk),
        .CE(\FSM_onehot_state[3]_i_1_n_0 ),
        .D(\FSM_onehot_state[0]_i_1_n_0 ),
        .PRE(reset),
        .Q(\FSM_onehot_state_reg_n_0_[0] ));
  (* FSM_ENCODED_STATES = "START:0010,WAIT:0100,IDLE:0001,DONE:1000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(clk),
        .CE(\FSM_onehot_state[3]_i_1_n_0 ),
        .CLR(reset),
        .D(\FSM_onehot_state_reg_n_0_[0] ),
        .Q(\FSM_onehot_state_reg_n_0_[1] ));
  (* FSM_ENCODED_STATES = "START:0010,WAIT:0100,IDLE:0001,DONE:1000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(clk),
        .CE(\FSM_onehot_state[3]_i_1_n_0 ),
        .CLR(reset),
        .D(\FSM_onehot_state_reg_n_0_[1] ),
        .Q(\FSM_onehot_state_reg_n_0_[2] ));
  (* FSM_ENCODED_STATES = "START:0010,WAIT:0100,IDLE:0001,DONE:1000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[3] 
       (.C(clk),
        .CE(\FSM_onehot_state[3]_i_1_n_0 ),
        .CLR(reset),
        .D(\FSM_onehot_state[3]_i_2_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[3] ));
  LUT6 #(
    .INIT(64'h5555445055550410)) 
    \addr_shift[0]_i_1 
       (.I0(state__0),
        .I1(rom_addr[3]),
        .I2(rom_addr[1]),
        .I3(Q),
        .I4(\rom_addr_reg[5]_0 ),
        .I5(rom_addr[2]),
        .O(D));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'hF635)) 
    \addr_shift[1]_i_2 
       (.I0(rom_addr[1]),
        .I1(Q),
        .I2(rom_addr[3]),
        .I3(rom_addr[2]),
        .O(\rom_addr_reg[1]_5 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_shift[2]_i_2 
       (.I0(rom_addr[1]),
        .I1(rom_addr[3]),
        .O(\rom_addr_reg[1]_1 ));
  LUT6 #(
    .INIT(64'hFFFEFFFEFFFFFFFE)) 
    \addr_shift[2]_i_3 
       (.I0(rom_addr[6]),
        .I1(rom_addr[7]),
        .I2(rom_addr[4]),
        .I3(rom_addr[5]),
        .I4(rom_addr[2]),
        .I5(Q),
        .O(\rom_addr_reg[6]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hEFFEEABA)) 
    \addr_shift[3]_i_2 
       (.I0(\rom_addr_reg[5]_0 ),
        .I1(rom_addr[1]),
        .I2(rom_addr[2]),
        .I3(Q),
        .I4(rom_addr[3]),
        .O(\rom_addr_reg[1]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hFFFFF5CF)) 
    \addr_shift[4]_i_2 
       (.I0(Q),
        .I1(rom_addr[3]),
        .I2(rom_addr[2]),
        .I3(rom_addr[1]),
        .I4(\rom_addr_reg[5]_0 ),
        .O(\rom_addr_reg[0]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h808C)) 
    \addr_shift[5]_i_2 
       (.I0(rom_addr[2]),
        .I1(rom_addr[3]),
        .I2(rom_addr[1]),
        .I3(Q),
        .O(\rom_addr_reg[2]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFFFC220)) 
    \addr_shift[6]_i_2 
       (.I0(Q),
        .I1(rom_addr[3]),
        .I2(rom_addr[2]),
        .I3(rom_addr[1]),
        .I4(\rom_addr_reg[5]_0 ),
        .O(\rom_addr_reg[0]_2 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h8804)) 
    \addr_shift[7]_i_6 
       (.I0(rom_addr[3]),
        .I1(rom_addr[2]),
        .I2(Q),
        .I3(rom_addr[1]),
        .O(\rom_addr_reg[3]_1 ));
  LUT6 #(
    .INIT(64'h5555555545504050)) 
    \data_shift[0]_i_1 
       (.I0(state__0),
        .I1(rom_addr[2]),
        .I2(rom_addr[1]),
        .I3(Q),
        .I4(rom_addr[3]),
        .I5(\rom_addr_reg[5]_0 ),
        .O(\FSM_sequential_state_reg[1] ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'hDA04)) 
    \data_shift[1]_i_2 
       (.I0(rom_addr[1]),
        .I1(rom_addr[2]),
        .I2(Q),
        .I3(rom_addr[3]),
        .O(\rom_addr_reg[1]_2 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFAAAEBAE)) 
    \data_shift[2]_i_2 
       (.I0(\rom_addr_reg[5]_0 ),
        .I1(Q),
        .I2(rom_addr[2]),
        .I3(rom_addr[3]),
        .I4(rom_addr[1]),
        .O(\rom_addr_reg[0]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'hA424)) 
    \data_shift[3]_i_2 
       (.I0(rom_addr[3]),
        .I1(Q),
        .I2(rom_addr[1]),
        .I3(rom_addr[2]),
        .O(\rom_addr_reg[3]_0 ));
  LUT6 #(
    .INIT(64'h00000000FFFFB600)) 
    \data_shift[4]_i_2 
       (.I0(rom_addr[2]),
        .I1(Q),
        .I2(rom_addr[3]),
        .I3(rom_addr[1]),
        .I4(\rom_addr_reg[5]_0 ),
        .I5(state__0),
        .O(\rom_addr_reg[2]_2 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'hE80C)) 
    \data_shift[5]_i_2 
       (.I0(rom_addr[1]),
        .I1(rom_addr[3]),
        .I2(Q),
        .I3(rom_addr[2]),
        .O(\rom_addr_reg[1]_3 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hB8C0)) 
    \data_shift[6]_i_2 
       (.I0(rom_addr[2]),
        .I1(Q),
        .I2(rom_addr[1]),
        .I3(rom_addr[3]),
        .O(\rom_addr_reg[2]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'hC825)) 
    \data_shift[7]_i_2 
       (.I0(rom_addr[1]),
        .I1(rom_addr[3]),
        .I2(Q),
        .I3(rom_addr[2]),
        .O(\rom_addr_reg[1]_4 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 delay_cnt0_carry
       (.CI(1'b0),
        .CO({delay_cnt0_carry_n_0,delay_cnt0_carry_n_1,delay_cnt0_carry_n_2,delay_cnt0_carry_n_3}),
        .CYINIT(\delay_cnt_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in5[4:1]),
        .S({\delay_cnt_reg_n_0_[4] ,\delay_cnt_reg_n_0_[3] ,\delay_cnt_reg_n_0_[2] ,\delay_cnt_reg_n_0_[1] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 delay_cnt0_carry__0
       (.CI(delay_cnt0_carry_n_0),
        .CO({delay_cnt0_carry__0_n_0,delay_cnt0_carry__0_n_1,delay_cnt0_carry__0_n_2,delay_cnt0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in5[8:5]),
        .S({\delay_cnt_reg_n_0_[8] ,\delay_cnt_reg_n_0_[7] ,\delay_cnt_reg_n_0_[6] ,\delay_cnt_reg_n_0_[5] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 delay_cnt0_carry__1
       (.CI(delay_cnt0_carry__0_n_0),
        .CO({delay_cnt0_carry__1_n_0,delay_cnt0_carry__1_n_1,delay_cnt0_carry__1_n_2,delay_cnt0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in5[12:9]),
        .S({\delay_cnt_reg_n_0_[12] ,\delay_cnt_reg_n_0_[11] ,\delay_cnt_reg_n_0_[10] ,\delay_cnt_reg_n_0_[9] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 delay_cnt0_carry__2
       (.CI(delay_cnt0_carry__1_n_0),
        .CO({delay_cnt0_carry__2_n_0,delay_cnt0_carry__2_n_1,delay_cnt0_carry__2_n_2,delay_cnt0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in5[16:13]),
        .S({\delay_cnt_reg_n_0_[16] ,\delay_cnt_reg_n_0_[15] ,\delay_cnt_reg_n_0_[14] ,\delay_cnt_reg_n_0_[13] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 delay_cnt0_carry__3
       (.CI(delay_cnt0_carry__2_n_0),
        .CO({NLW_delay_cnt0_carry__3_CO_UNCONNECTED[3:2],delay_cnt0_carry__3_n_2,delay_cnt0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_delay_cnt0_carry__3_O_UNCONNECTED[3],in5[19:17]}),
        .S({1'b0,\delay_cnt_reg_n_0_[19] ,\delay_cnt_reg_n_0_[18] ,\delay_cnt_reg_n_0_[17] }));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \delay_cnt[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(\delay_cnt_reg_n_0_[0] ),
        .O(\delay_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hFEEE)) 
    \delay_cnt[10]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(in5[10]),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\delay_cnt[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hFEEE)) 
    \delay_cnt[11]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(in5[11]),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\delay_cnt[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \delay_cnt[12]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(in5[12]),
        .O(\delay_cnt[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hFEEE)) 
    \delay_cnt[13]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(in5[13]),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\delay_cnt[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \delay_cnt[14]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(in5[14]),
        .O(\delay_cnt[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \delay_cnt[15]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(in5[15]),
        .O(\delay_cnt[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hFEEE)) 
    \delay_cnt[16]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(in5[16]),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\delay_cnt[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hFEEE)) 
    \delay_cnt[17]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(in5[17]),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\delay_cnt[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hFEEE)) 
    \delay_cnt[18]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(in5[18]),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\delay_cnt[18]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hBA)) 
    \delay_cnt[19]_i_1 
       (.I0(\rom_addr[7]_i_1_n_0 ),
        .I1(\FSM_onehot_state[3]_i_3_n_0 ),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .O(delay_cnt));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hFEEE)) 
    \delay_cnt[19]_i_2 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(in5[19]),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\delay_cnt[19]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \delay_cnt[1]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(in5[1]),
        .O(\delay_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \delay_cnt[2]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(in5[2]),
        .O(\delay_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hFEEE)) 
    \delay_cnt[3]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(in5[3]),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\delay_cnt[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hFEEE)) 
    \delay_cnt[4]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(in5[4]),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\delay_cnt[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hFEEE)) 
    \delay_cnt[5]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(in5[5]),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\delay_cnt[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \delay_cnt[6]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(in5[6]),
        .O(\delay_cnt[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hFEEE)) 
    \delay_cnt[7]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(in5[7]),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\delay_cnt[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \delay_cnt[8]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(in5[8]),
        .O(\delay_cnt[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hFEEE)) 
    \delay_cnt[9]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(in5[9]),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\delay_cnt[9]_i_1_n_0 ));
  FDCE \delay_cnt_reg[0] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[0]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[0] ));
  FDCE \delay_cnt_reg[10] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[10]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[10] ));
  FDCE \delay_cnt_reg[11] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[11]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[11] ));
  FDCE \delay_cnt_reg[12] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[12]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[12] ));
  FDCE \delay_cnt_reg[13] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[13]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[13] ));
  FDCE \delay_cnt_reg[14] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[14]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[14] ));
  FDCE \delay_cnt_reg[15] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[15]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[15] ));
  FDCE \delay_cnt_reg[16] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[16]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[16] ));
  FDCE \delay_cnt_reg[17] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[17]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[17] ));
  FDCE \delay_cnt_reg[18] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[18]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[18] ));
  FDCE \delay_cnt_reg[19] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[19]_i_2_n_0 ),
        .Q(\delay_cnt_reg_n_0_[19] ));
  FDCE \delay_cnt_reg[1] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[1]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[1] ));
  FDCE \delay_cnt_reg[2] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[2]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[2] ));
  FDCE \delay_cnt_reg[3] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[3]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[3] ));
  FDCE \delay_cnt_reg[4] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[4]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[4] ));
  FDCE \delay_cnt_reg[5] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[5]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[5] ));
  FDCE \delay_cnt_reg[6] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[6]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[6] ));
  FDCE \delay_cnt_reg[7] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[7]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[7] ));
  FDCE \delay_cnt_reg[8] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[8]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[8] ));
  FDCE \delay_cnt_reg[9] 
       (.C(clk),
        .CE(delay_cnt),
        .CLR(reset),
        .D(\delay_cnt[9]_i_1_n_0 ),
        .Q(\delay_cnt_reg_n_0_[9] ));
  LUT2 #(
    .INIT(4'hE)) 
    done_i_1
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(config_done),
        .O(done_i_1_n_0));
  FDCE done_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(reset),
        .D(done_i_1_n_0),
        .Q(config_done));
  LUT1 #(
    .INIT(2'h1)) 
    \rom_addr[0]_i_1 
       (.I0(Q),
        .O(\rom_addr[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rom_addr[1]_i_1 
       (.I0(Q),
        .I1(rom_addr[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rom_addr[2]_i_1 
       (.I0(rom_addr[2]),
        .I1(rom_addr[1]),
        .I2(Q),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \rom_addr[3]_i_1 
       (.I0(rom_addr[3]),
        .I1(rom_addr[2]),
        .I2(Q),
        .I3(rom_addr[1]),
        .O(p_0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \rom_addr[4]_i_1 
       (.I0(rom_addr[4]),
        .I1(rom_addr[2]),
        .I2(Q),
        .I3(rom_addr[3]),
        .I4(rom_addr[1]),
        .O(p_0_in[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \rom_addr[5]_i_1 
       (.I0(rom_addr[1]),
        .I1(rom_addr[3]),
        .I2(Q),
        .I3(rom_addr[2]),
        .I4(rom_addr[4]),
        .I5(rom_addr[5]),
        .O(p_0_in[5]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \rom_addr[6]_i_1 
       (.I0(rom_addr[6]),
        .I1(\rom_addr_reg[1]_1 ),
        .I2(Q),
        .I3(rom_addr[2]),
        .I4(rom_addr[4]),
        .I5(rom_addr[5]),
        .O(p_0_in[6]));
  LUT6 #(
    .INIT(64'h8088888888888888)) 
    \rom_addr[7]_i_1 
       (.I0(sccb_ready),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(\rom_addr_reg[5]_0 ),
        .I3(rom_addr[2]),
        .I4(rom_addr[3]),
        .I5(\rom_addr[7]_i_3_n_0 ),
        .O(\rom_addr[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rom_addr[7]_i_2 
       (.I0(rom_addr[7]),
        .I1(\rom_addr[7]_i_4_n_0 ),
        .I2(rom_addr[6]),
        .O(p_0_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rom_addr[7]_i_3 
       (.I0(Q),
        .I1(rom_addr[1]),
        .O(\rom_addr[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \rom_addr[7]_i_4 
       (.I0(rom_addr[5]),
        .I1(rom_addr[4]),
        .I2(rom_addr[2]),
        .I3(Q),
        .I4(rom_addr[3]),
        .I5(rom_addr[1]),
        .O(\rom_addr[7]_i_4_n_0 ));
  FDCE \rom_addr_reg[0] 
       (.C(clk),
        .CE(\rom_addr[7]_i_1_n_0 ),
        .CLR(reset),
        .D(\rom_addr[0]_i_1_n_0 ),
        .Q(Q));
  FDCE \rom_addr_reg[1] 
       (.C(clk),
        .CE(\rom_addr[7]_i_1_n_0 ),
        .CLR(reset),
        .D(p_0_in[1]),
        .Q(rom_addr[1]));
  FDCE \rom_addr_reg[2] 
       (.C(clk),
        .CE(\rom_addr[7]_i_1_n_0 ),
        .CLR(reset),
        .D(p_0_in[2]),
        .Q(rom_addr[2]));
  FDCE \rom_addr_reg[3] 
       (.C(clk),
        .CE(\rom_addr[7]_i_1_n_0 ),
        .CLR(reset),
        .D(p_0_in[3]),
        .Q(rom_addr[3]));
  FDCE \rom_addr_reg[4] 
       (.C(clk),
        .CE(\rom_addr[7]_i_1_n_0 ),
        .CLR(reset),
        .D(p_0_in[4]),
        .Q(rom_addr[4]));
  FDCE \rom_addr_reg[5] 
       (.C(clk),
        .CE(\rom_addr[7]_i_1_n_0 ),
        .CLR(reset),
        .D(p_0_in[5]),
        .Q(rom_addr[5]));
  FDCE \rom_addr_reg[6] 
       (.C(clk),
        .CE(\rom_addr[7]_i_1_n_0 ),
        .CLR(reset),
        .D(p_0_in[6]),
        .Q(rom_addr[6]));
  FDCE \rom_addr_reg[7] 
       (.C(clk),
        .CE(\rom_addr[7]_i_1_n_0 ),
        .CLR(reset),
        .D(p_0_in[7]),
        .Q(rom_addr[7]));
  LUT3 #(
    .INIT(8'hDC)) 
    sccb_start_i_1
       (.I0(\FSM_onehot_state_reg_n_0_[2] ),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .I2(sccb_start),
        .O(sccb_start_i_1_n_0));
  FDCE sccb_start_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(reset),
        .D(sccb_start_i_1_n_0),
        .Q(sccb_start));
endmodule

(* ORIG_REF_NAME = "sccb_controller" *) 
module ov7670_top_ov7670_config_0_0_sccb_controller
   (sccb_ready,
    sioc,
    \FSM_sequential_state_reg[1]_0 ,
    siod,
    clk,
    reset,
    sccb_start,
    \data_shift_reg[6]_0 ,
    \data_shift_reg[6]_1 ,
    Q,
    \addr_shift_reg[2]_0 ,
    \addr_shift_reg[2]_1 ,
    \addr_shift_reg[3]_0 ,
    \data_shift_reg[1]_0 ,
    \data_shift_reg[3]_0 ,
    \data_shift_reg[5]_0 ,
    \data_shift_reg[7]_0 ,
    \addr_shift_reg[4]_0 ,
    \data_shift_reg[2]_0 ,
    \addr_shift_reg[6]_0 ,
    \addr_shift_reg[1]_0 ,
    \addr_shift_reg[7]_0 ,
    \addr_shift_reg[5]_0 ,
    \data_shift_reg[4]_0 ,
    D,
    \data_shift_reg[0]_0 );
  output sccb_ready;
  output sioc;
  output [0:0]\FSM_sequential_state_reg[1]_0 ;
  output siod;
  input clk;
  input reset;
  input sccb_start;
  input \data_shift_reg[6]_0 ;
  input \data_shift_reg[6]_1 ;
  input [0:0]Q;
  input \addr_shift_reg[2]_0 ;
  input \addr_shift_reg[2]_1 ;
  input \addr_shift_reg[3]_0 ;
  input \data_shift_reg[1]_0 ;
  input \data_shift_reg[3]_0 ;
  input \data_shift_reg[5]_0 ;
  input \data_shift_reg[7]_0 ;
  input \addr_shift_reg[4]_0 ;
  input \data_shift_reg[2]_0 ;
  input \addr_shift_reg[6]_0 ;
  input \addr_shift_reg[1]_0 ;
  input \addr_shift_reg[7]_0 ;
  input \addr_shift_reg[5]_0 ;
  input \data_shift_reg[4]_0 ;
  input [0:0]D;
  input [0:0]\data_shift_reg[0]_0 ;

  wire [0:0]D;
  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state[2]_i_1_n_0 ;
  wire \FSM_sequential_state[2]_i_2_n_0 ;
  wire \FSM_sequential_state[2]_i_3_n_0 ;
  wire [0:0]\FSM_sequential_state_reg[1]_0 ;
  wire [0:0]Q;
  wire [7:1]addr_shift;
  wire \addr_shift[7]_i_1_n_0 ;
  wire \addr_shift[7]_i_3_n_0 ;
  wire \addr_shift[7]_i_4_n_0 ;
  wire \addr_shift[7]_i_5_n_0 ;
  wire \addr_shift_reg[1]_0 ;
  wire \addr_shift_reg[2]_0 ;
  wire \addr_shift_reg[2]_1 ;
  wire \addr_shift_reg[3]_0 ;
  wire \addr_shift_reg[4]_0 ;
  wire \addr_shift_reg[5]_0 ;
  wire \addr_shift_reg[6]_0 ;
  wire \addr_shift_reg[7]_0 ;
  wire \addr_shift_reg_n_0_[0] ;
  wire \addr_shift_reg_n_0_[1] ;
  wire \addr_shift_reg_n_0_[2] ;
  wire \addr_shift_reg_n_0_[3] ;
  wire \addr_shift_reg_n_0_[4] ;
  wire \addr_shift_reg_n_0_[5] ;
  wire \addr_shift_reg_n_0_[6] ;
  wire \addr_shift_reg_n_0_[7] ;
  wire \bit_cnt[0]_i_1_n_0 ;
  wire \bit_cnt[1]_i_1_n_0 ;
  wire \bit_cnt[2]_i_1_n_0 ;
  wire \bit_cnt[3]_i_1_n_0 ;
  wire \bit_cnt[3]_i_2_n_0 ;
  wire \bit_cnt[3]_i_3_n_0 ;
  wire \bit_cnt[3]_i_4_n_0 ;
  wire \bit_cnt[3]_i_5_n_0 ;
  wire \bit_cnt[3]_i_6_n_0 ;
  wire \bit_cnt[3]_i_7_n_0 ;
  wire \bit_cnt_reg_n_0_[0] ;
  wire \bit_cnt_reg_n_0_[1] ;
  wire \bit_cnt_reg_n_0_[2] ;
  wire \bit_cnt_reg_n_0_[3] ;
  wire clk;
  wire [7:0]clk_cnt;
  wire \clk_cnt[0]_i_1_n_0 ;
  wire \clk_cnt[1]_i_1_n_0 ;
  wire \clk_cnt[2]_i_1_n_0 ;
  wire \clk_cnt[2]_i_2_n_0 ;
  wire \clk_cnt[3]_i_1_n_0 ;
  wire \clk_cnt[4]_i_1_n_0 ;
  wire \clk_cnt[5]_i_1_n_0 ;
  wire \clk_cnt[6]_i_1_n_0 ;
  wire \clk_cnt[7]_i_1_n_0 ;
  wire \clk_cnt[7]_i_2_n_0 ;
  wire [7:1]data_shift;
  wire [0:0]\data_shift_reg[0]_0 ;
  wire \data_shift_reg[1]_0 ;
  wire \data_shift_reg[2]_0 ;
  wire \data_shift_reg[3]_0 ;
  wire \data_shift_reg[4]_0 ;
  wire \data_shift_reg[5]_0 ;
  wire \data_shift_reg[6]_0 ;
  wire \data_shift_reg[6]_1 ;
  wire \data_shift_reg[7]_0 ;
  wire \data_shift_reg_n_0_[0] ;
  wire \data_shift_reg_n_0_[1] ;
  wire \data_shift_reg_n_0_[2] ;
  wire \data_shift_reg_n_0_[3] ;
  wire \data_shift_reg_n_0_[4] ;
  wire \data_shift_reg_n_0_[5] ;
  wire \data_shift_reg_n_0_[6] ;
  wire \data_shift_reg_n_0_[7] ;
  wire [7:1]id_shift;
  wire [1:1]id_shift0_in;
  wire \id_shift[6]_i_1_n_0 ;
  wire \id_shift[7]_i_1_n_0 ;
  wire p_0_in;
  wire \phase_cnt[0]_i_1_n_0 ;
  wire \phase_cnt[1]_i_1_n_0 ;
  wire \phase_cnt_reg_n_0_[0] ;
  wire \phase_cnt_reg_n_0_[1] ;
  wire \quarter_cnt[0]_i_1_n_0 ;
  wire \quarter_cnt[1]_i_1_n_0 ;
  wire \quarter_cnt[1]_i_2_n_0 ;
  wire \quarter_cnt_reg_n_0_[0] ;
  wire \quarter_cnt_reg_n_0_[1] ;
  wire ready_i_1_n_0;
  wire reset;
  wire sccb_ready;
  wire sccb_start;
  wire sioc;
  wire sioc_i_1_n_0;
  wire sioc_i_2_n_0;
  wire sioc_i_3_n_0;
  wire sioc_i_4_n_0;
  wire sioc_i_6_n_0;
  wire siod;
  wire siod_oe_i_1_n_0;
  wire siod_oe_i_2_n_0;
  wire siod_oe_reg_n_0;
  wire siod_out;
  wire siod_out_i_1_n_0;
  wire siod_out_i_3_n_0;
  wire siod_out_i_4_n_0;
  wire siod_out_reg_n_0;
  wire [2:0]state__0;

  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'h0F70)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(\FSM_sequential_state_reg[1]_0 ),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state[2]_i_2_n_0 ),
        .I3(state__0[0]),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5515FFFF44440000)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(state__0[2]),
        .I1(state__0[0]),
        .I2(\phase_cnt_reg_n_0_[1] ),
        .I3(\phase_cnt_reg_n_0_[0] ),
        .I4(\FSM_sequential_state[2]_i_2_n_0 ),
        .I5(\FSM_sequential_state_reg[1]_0 ),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0055FFFF20000000)) 
    \FSM_sequential_state[2]_i_1 
       (.I0(\FSM_sequential_state_reg[1]_0 ),
        .I1(\phase_cnt_reg_n_0_[0] ),
        .I2(\phase_cnt_reg_n_0_[1] ),
        .I3(state__0[0]),
        .I4(\FSM_sequential_state[2]_i_2_n_0 ),
        .I5(state__0[2]),
        .O(\FSM_sequential_state[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h000000F2)) 
    \FSM_sequential_state[2]_i_2 
       (.I0(\FSM_sequential_state[2]_i_3_n_0 ),
        .I1(\addr_shift[7]_i_4_n_0 ),
        .I2(\quarter_cnt[1]_i_2_n_0 ),
        .I3(\addr_shift[7]_i_3_n_0 ),
        .I4(\clk_cnt[2]_i_2_n_0 ),
        .O(\FSM_sequential_state[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT5 #(
    .INIT(32'h3E000000)) 
    \FSM_sequential_state[2]_i_3 
       (.I0(state__0[0]),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(\quarter_cnt_reg_n_0_[1] ),
        .I4(\quarter_cnt_reg_n_0_[0] ),
        .O(\FSM_sequential_state[2]_i_3_n_0 ));
  (* FSM_ENCODED_STATES = "IDLE:000,START:001,ACK:011,WAIT:101,SEND:010,STOP:100" *) 
  FDCE \FSM_sequential_state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state__0[0]));
  (* FSM_ENCODED_STATES = "IDLE:000,START:001,ACK:011,WAIT:101,SEND:010,STOP:100" *) 
  FDCE \FSM_sequential_state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(\FSM_sequential_state_reg[1]_0 ));
  (* FSM_ENCODED_STATES = "IDLE:000,START:001,ACK:011,WAIT:101,SEND:010,STOP:100" *) 
  FDCE \FSM_sequential_state_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset),
        .D(\FSM_sequential_state[2]_i_1_n_0 ),
        .Q(state__0[2]));
  LUT5 #(
    .INIT(32'h2F2F2F20)) 
    \addr_shift[1]_i_1 
       (.I0(\addr_shift_reg_n_0_[0] ),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(\data_shift_reg[6]_0 ),
        .I4(\addr_shift_reg[1]_0 ),
        .O(addr_shift[1]));
  LUT6 #(
    .INIT(64'h2F2F2F2F2F202020)) 
    \addr_shift[2]_i_1 
       (.I0(\addr_shift_reg_n_0_[1] ),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(Q),
        .I4(\addr_shift_reg[2]_0 ),
        .I5(\addr_shift_reg[2]_1 ),
        .O(addr_shift[2]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT4 #(
    .INIT(16'h2F20)) 
    \addr_shift[3]_i_1 
       (.I0(\addr_shift_reg_n_0_[2] ),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(\addr_shift_reg[3]_0 ),
        .O(addr_shift[3]));
  LUT4 #(
    .INIT(16'h2F20)) 
    \addr_shift[4]_i_1 
       (.I0(\addr_shift_reg_n_0_[3] ),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(\addr_shift_reg[4]_0 ),
        .O(addr_shift[4]));
  LUT5 #(
    .INIT(32'h2F2F2F20)) 
    \addr_shift[5]_i_1 
       (.I0(\addr_shift_reg_n_0_[4] ),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(\data_shift_reg[6]_0 ),
        .I4(\addr_shift_reg[5]_0 ),
        .O(addr_shift[5]));
  LUT4 #(
    .INIT(16'h2F20)) 
    \addr_shift[6]_i_1 
       (.I0(\addr_shift_reg_n_0_[5] ),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(\addr_shift_reg[6]_0 ),
        .O(addr_shift[6]));
  LUT6 #(
    .INIT(64'h0101010100000100)) 
    \addr_shift[7]_i_1 
       (.I0(reset),
        .I1(\clk_cnt[2]_i_2_n_0 ),
        .I2(\addr_shift[7]_i_3_n_0 ),
        .I3(\addr_shift[7]_i_4_n_0 ),
        .I4(\addr_shift[7]_i_5_n_0 ),
        .I5(\quarter_cnt[1]_i_2_n_0 ),
        .O(\addr_shift[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h2F2F2F20)) 
    \addr_shift[7]_i_2 
       (.I0(\addr_shift_reg_n_0_[6] ),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(\data_shift_reg[6]_0 ),
        .I4(\addr_shift_reg[7]_0 ),
        .O(addr_shift[7]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \addr_shift[7]_i_3 
       (.I0(clk_cnt[2]),
        .I1(clk_cnt[0]),
        .I2(clk_cnt[1]),
        .O(\addr_shift[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h1111111101111111)) 
    \addr_shift[7]_i_4 
       (.I0(state__0[0]),
        .I1(state__0[2]),
        .I2(\bit_cnt_reg_n_0_[1] ),
        .I3(\bit_cnt_reg_n_0_[0] ),
        .I4(\bit_cnt_reg_n_0_[2] ),
        .I5(\bit_cnt_reg_n_0_[3] ),
        .O(\addr_shift[7]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \addr_shift[7]_i_5 
       (.I0(\quarter_cnt_reg_n_0_[0] ),
        .I1(\quarter_cnt_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .O(\addr_shift[7]_i_5_n_0 ));
  FDRE \addr_shift_reg[0] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(D),
        .Q(\addr_shift_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \addr_shift_reg[1] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(addr_shift[1]),
        .Q(\addr_shift_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \addr_shift_reg[2] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(addr_shift[2]),
        .Q(\addr_shift_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \addr_shift_reg[3] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(addr_shift[3]),
        .Q(\addr_shift_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \addr_shift_reg[4] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(addr_shift[4]),
        .Q(\addr_shift_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \addr_shift_reg[5] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(addr_shift[5]),
        .Q(\addr_shift_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \addr_shift_reg[6] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(addr_shift[6]),
        .Q(\addr_shift_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \addr_shift_reg[7] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(addr_shift[7]),
        .Q(\addr_shift_reg_n_0_[7] ),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \bit_cnt[0]_i_1 
       (.I0(\bit_cnt_reg_n_0_[0] ),
        .O(\bit_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \bit_cnt[1]_i_1 
       (.I0(\bit_cnt_reg_n_0_[0] ),
        .I1(\bit_cnt_reg_n_0_[1] ),
        .O(\bit_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \bit_cnt[2]_i_1 
       (.I0(\bit_cnt_reg_n_0_[2] ),
        .I1(\bit_cnt_reg_n_0_[1] ),
        .I2(\bit_cnt_reg_n_0_[0] ),
        .O(\bit_cnt[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFF40FF40FF400000)) 
    \bit_cnt[3]_i_1 
       (.I0(reset),
        .I1(p_0_in),
        .I2(\bit_cnt[3]_i_4_n_0 ),
        .I3(\bit_cnt[3]_i_5_n_0 ),
        .I4(state__0[0]),
        .I5(state__0[2]),
        .O(\bit_cnt[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAAEA)) 
    \bit_cnt[3]_i_2 
       (.I0(\bit_cnt[3]_i_5_n_0 ),
        .I1(\bit_cnt[3]_i_4_n_0 ),
        .I2(p_0_in),
        .I3(reset),
        .O(\bit_cnt[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \bit_cnt[3]_i_3 
       (.I0(\bit_cnt_reg_n_0_[3] ),
        .I1(\bit_cnt_reg_n_0_[2] ),
        .I2(\bit_cnt_reg_n_0_[0] ),
        .I3(\bit_cnt_reg_n_0_[1] ),
        .O(\bit_cnt[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \bit_cnt[3]_i_4 
       (.I0(\addr_shift[7]_i_4_n_0 ),
        .I1(\FSM_sequential_state_reg[1]_0 ),
        .I2(\quarter_cnt_reg_n_0_[1] ),
        .I3(\quarter_cnt_reg_n_0_[0] ),
        .O(\bit_cnt[3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h01000000)) 
    \bit_cnt[3]_i_5 
       (.I0(reset),
        .I1(\clk_cnt[2]_i_2_n_0 ),
        .I2(\addr_shift[7]_i_3_n_0 ),
        .I3(\bit_cnt[3]_i_6_n_0 ),
        .I4(\bit_cnt[3]_i_7_n_0 ),
        .O(\bit_cnt[3]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'h0080)) 
    \bit_cnt[3]_i_6 
       (.I0(state__0[0]),
        .I1(\quarter_cnt_reg_n_0_[0] ),
        .I2(\quarter_cnt_reg_n_0_[1] ),
        .I3(state__0[2]),
        .O(\bit_cnt[3]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'hDF)) 
    \bit_cnt[3]_i_7 
       (.I0(\phase_cnt_reg_n_0_[1] ),
        .I1(\phase_cnt_reg_n_0_[0] ),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .O(\bit_cnt[3]_i_7_n_0 ));
  FDRE \bit_cnt_reg[0] 
       (.C(clk),
        .CE(\bit_cnt[3]_i_2_n_0 ),
        .D(\bit_cnt[0]_i_1_n_0 ),
        .Q(\bit_cnt_reg_n_0_[0] ),
        .R(\bit_cnt[3]_i_1_n_0 ));
  FDRE \bit_cnt_reg[1] 
       (.C(clk),
        .CE(\bit_cnt[3]_i_2_n_0 ),
        .D(\bit_cnt[1]_i_1_n_0 ),
        .Q(\bit_cnt_reg_n_0_[1] ),
        .R(\bit_cnt[3]_i_1_n_0 ));
  FDRE \bit_cnt_reg[2] 
       (.C(clk),
        .CE(\bit_cnt[3]_i_2_n_0 ),
        .D(\bit_cnt[2]_i_1_n_0 ),
        .Q(\bit_cnt_reg_n_0_[2] ),
        .R(\bit_cnt[3]_i_1_n_0 ));
  FDRE \bit_cnt_reg[3] 
       (.C(clk),
        .CE(\bit_cnt[3]_i_2_n_0 ),
        .D(\bit_cnt[3]_i_3_n_0 ),
        .Q(\bit_cnt_reg_n_0_[3] ),
        .R(\bit_cnt[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \clk_cnt[0]_i_1 
       (.I0(clk_cnt[0]),
        .I1(p_0_in),
        .O(\clk_cnt[0]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h28)) 
    \clk_cnt[1]_i_1 
       (.I0(\clk_cnt[2]_i_2_n_0 ),
        .I1(clk_cnt[0]),
        .I2(clk_cnt[1]),
        .O(\clk_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \clk_cnt[2]_i_1 
       (.I0(\clk_cnt[2]_i_2_n_0 ),
        .I1(clk_cnt[1]),
        .I2(clk_cnt[0]),
        .I3(clk_cnt[2]),
        .O(\clk_cnt[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \clk_cnt[2]_i_2 
       (.I0(clk_cnt[7]),
        .I1(clk_cnt[3]),
        .I2(clk_cnt[4]),
        .I3(clk_cnt[6]),
        .I4(clk_cnt[5]),
        .O(\clk_cnt[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT5 #(
    .INIT(32'h15554000)) 
    \clk_cnt[3]_i_1 
       (.I0(p_0_in),
        .I1(clk_cnt[0]),
        .I2(clk_cnt[1]),
        .I3(clk_cnt[2]),
        .I4(clk_cnt[3]),
        .O(\clk_cnt[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000007FFF8000)) 
    \clk_cnt[4]_i_1 
       (.I0(clk_cnt[3]),
        .I1(clk_cnt[2]),
        .I2(clk_cnt[1]),
        .I3(clk_cnt[0]),
        .I4(clk_cnt[4]),
        .I5(p_0_in),
        .O(\clk_cnt[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'h41)) 
    \clk_cnt[5]_i_1 
       (.I0(p_0_in),
        .I1(\clk_cnt[7]_i_2_n_0 ),
        .I2(clk_cnt[5]),
        .O(\clk_cnt[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'h4510)) 
    \clk_cnt[6]_i_1 
       (.I0(p_0_in),
        .I1(\clk_cnt[7]_i_2_n_0 ),
        .I2(clk_cnt[5]),
        .I3(clk_cnt[6]),
        .O(\clk_cnt[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT5 #(
    .INIT(32'h55550040)) 
    \clk_cnt[7]_i_1 
       (.I0(p_0_in),
        .I1(clk_cnt[6]),
        .I2(clk_cnt[5]),
        .I3(\clk_cnt[7]_i_2_n_0 ),
        .I4(clk_cnt[7]),
        .O(\clk_cnt[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \clk_cnt[7]_i_2 
       (.I0(clk_cnt[4]),
        .I1(clk_cnt[3]),
        .I2(clk_cnt[2]),
        .I3(clk_cnt[1]),
        .I4(clk_cnt[0]),
        .O(\clk_cnt[7]_i_2_n_0 ));
  FDCE \clk_cnt_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset),
        .D(\clk_cnt[0]_i_1_n_0 ),
        .Q(clk_cnt[0]));
  FDCE \clk_cnt_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset),
        .D(\clk_cnt[1]_i_1_n_0 ),
        .Q(clk_cnt[1]));
  FDCE \clk_cnt_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset),
        .D(\clk_cnt[2]_i_1_n_0 ),
        .Q(clk_cnt[2]));
  FDCE \clk_cnt_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset),
        .D(\clk_cnt[3]_i_1_n_0 ),
        .Q(clk_cnt[3]));
  FDCE \clk_cnt_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset),
        .D(\clk_cnt[4]_i_1_n_0 ),
        .Q(clk_cnt[4]));
  FDCE \clk_cnt_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset),
        .D(\clk_cnt[5]_i_1_n_0 ),
        .Q(clk_cnt[5]));
  FDCE \clk_cnt_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset),
        .D(\clk_cnt[6]_i_1_n_0 ),
        .Q(clk_cnt[6]));
  FDCE \clk_cnt_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset),
        .D(\clk_cnt[7]_i_1_n_0 ),
        .Q(clk_cnt[7]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT5 #(
    .INIT(32'h2F2F2F20)) 
    \data_shift[1]_i_1 
       (.I0(\data_shift_reg_n_0_[0] ),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(\data_shift_reg[6]_0 ),
        .I4(\data_shift_reg[1]_0 ),
        .O(data_shift[1]));
  LUT4 #(
    .INIT(16'h2F20)) 
    \data_shift[2]_i_1 
       (.I0(\data_shift_reg_n_0_[1] ),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(\data_shift_reg[2]_0 ),
        .O(data_shift[2]));
  LUT5 #(
    .INIT(32'h2F2F2F20)) 
    \data_shift[3]_i_1 
       (.I0(\data_shift_reg_n_0_[2] ),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(\data_shift_reg[6]_0 ),
        .I4(\data_shift_reg[3]_0 ),
        .O(data_shift[3]));
  LUT4 #(
    .INIT(16'hFF40)) 
    \data_shift[4]_i_1 
       (.I0(state__0[2]),
        .I1(\FSM_sequential_state_reg[1]_0 ),
        .I2(\data_shift_reg_n_0_[3] ),
        .I3(\data_shift_reg[4]_0 ),
        .O(data_shift[4]));
  LUT5 #(
    .INIT(32'h2F2F2F20)) 
    \data_shift[5]_i_1 
       (.I0(\data_shift_reg_n_0_[4] ),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(\data_shift_reg[6]_0 ),
        .I4(\data_shift_reg[5]_0 ),
        .O(data_shift[5]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT5 #(
    .INIT(32'h2F2F2F20)) 
    \data_shift[6]_i_1 
       (.I0(\data_shift_reg_n_0_[5] ),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(\data_shift_reg[6]_0 ),
        .I4(\data_shift_reg[6]_1 ),
        .O(data_shift[6]));
  LUT5 #(
    .INIT(32'h2F2F2F20)) 
    \data_shift[7]_i_1 
       (.I0(\data_shift_reg_n_0_[6] ),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(\data_shift_reg[6]_0 ),
        .I4(\data_shift_reg[7]_0 ),
        .O(data_shift[7]));
  FDRE \data_shift_reg[0] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(\data_shift_reg[0]_0 ),
        .Q(\data_shift_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \data_shift_reg[1] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(data_shift[1]),
        .Q(\data_shift_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \data_shift_reg[2] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(data_shift[2]),
        .Q(\data_shift_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \data_shift_reg[3] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(data_shift[3]),
        .Q(\data_shift_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \data_shift_reg[4] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(data_shift[4]),
        .Q(\data_shift_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \data_shift_reg[5] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(data_shift[5]),
        .Q(\data_shift_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \data_shift_reg[6] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(data_shift[6]),
        .Q(\data_shift_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \data_shift_reg[7] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(data_shift[7]),
        .Q(\data_shift_reg_n_0_[7] ),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \id_shift[1]_i_1 
       (.I0(\FSM_sequential_state_reg[1]_0 ),
        .O(id_shift0_in));
  LUT5 #(
    .INIT(32'h30FFAAAA)) 
    \id_shift[6]_i_1 
       (.I0(id_shift[6]),
        .I1(state__0[2]),
        .I2(id_shift[5]),
        .I3(\FSM_sequential_state_reg[1]_0 ),
        .I4(\addr_shift[7]_i_1_n_0 ),
        .O(\id_shift[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hD0)) 
    \id_shift[7]_i_1 
       (.I0(\FSM_sequential_state_reg[1]_0 ),
        .I1(state__0[2]),
        .I2(\addr_shift[7]_i_1_n_0 ),
        .O(\id_shift[7]_i_1_n_0 ));
  FDRE \id_shift_reg[1] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(id_shift0_in),
        .Q(id_shift[1]),
        .R(1'b0));
  FDRE \id_shift_reg[2] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(id_shift[1]),
        .Q(id_shift[2]),
        .R(\id_shift[7]_i_1_n_0 ));
  FDRE \id_shift_reg[3] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(id_shift[2]),
        .Q(id_shift[3]),
        .R(\id_shift[7]_i_1_n_0 ));
  FDRE \id_shift_reg[4] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(id_shift[3]),
        .Q(id_shift[4]),
        .R(\id_shift[7]_i_1_n_0 ));
  FDRE \id_shift_reg[5] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(id_shift[4]),
        .Q(id_shift[5]),
        .R(\id_shift[7]_i_1_n_0 ));
  FDRE \id_shift_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\id_shift[6]_i_1_n_0 ),
        .Q(id_shift[6]),
        .R(1'b0));
  FDRE \id_shift_reg[7] 
       (.C(clk),
        .CE(\addr_shift[7]_i_1_n_0 ),
        .D(id_shift[6]),
        .Q(id_shift[7]),
        .R(\id_shift[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'h0F20)) 
    \phase_cnt[0]_i_1 
       (.I0(\FSM_sequential_state_reg[1]_0 ),
        .I1(state__0[2]),
        .I2(\bit_cnt[3]_i_5_n_0 ),
        .I3(\phase_cnt_reg_n_0_[0] ),
        .O(\phase_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT5 #(
    .INIT(32'h04FF0800)) 
    \phase_cnt[1]_i_1 
       (.I0(\phase_cnt_reg_n_0_[0] ),
        .I1(\FSM_sequential_state_reg[1]_0 ),
        .I2(state__0[2]),
        .I3(\bit_cnt[3]_i_5_n_0 ),
        .I4(\phase_cnt_reg_n_0_[1] ),
        .O(\phase_cnt[1]_i_1_n_0 ));
  FDRE \phase_cnt_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\phase_cnt[0]_i_1_n_0 ),
        .Q(\phase_cnt_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \phase_cnt_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\phase_cnt[1]_i_1_n_0 ),
        .Q(\phase_cnt_reg_n_0_[1] ),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0000FFFF77670000)) 
    \quarter_cnt[0]_i_1 
       (.I0(state__0[2]),
        .I1(\FSM_sequential_state_reg[1]_0 ),
        .I2(sccb_start),
        .I3(state__0[0]),
        .I4(p_0_in),
        .I5(\quarter_cnt_reg_n_0_[0] ),
        .O(\quarter_cnt[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0015FFFF002A0000)) 
    \quarter_cnt[1]_i_1 
       (.I0(\quarter_cnt_reg_n_0_[0] ),
        .I1(state__0[2]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(\quarter_cnt[1]_i_2_n_0 ),
        .I4(p_0_in),
        .I5(\quarter_cnt_reg_n_0_[1] ),
        .O(\quarter_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'h0002)) 
    \quarter_cnt[1]_i_2 
       (.I0(sccb_start),
        .I1(state__0[0]),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .I3(state__0[2]),
        .O(\quarter_cnt[1]_i_2_n_0 ));
  FDCE \quarter_cnt_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset),
        .D(\quarter_cnt[0]_i_1_n_0 ),
        .Q(\quarter_cnt_reg_n_0_[0] ));
  FDCE \quarter_cnt_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset),
        .D(\quarter_cnt[1]_i_1_n_0 ),
        .Q(\quarter_cnt_reg_n_0_[1] ));
  LUT6 #(
    .INIT(64'hFFFFFFF700000004)) 
    ready_i_1
       (.I0(sccb_start),
        .I1(p_0_in),
        .I2(state__0[0]),
        .I3(\FSM_sequential_state_reg[1]_0 ),
        .I4(state__0[2]),
        .I5(sccb_ready),
        .O(ready_i_1_n_0));
  FDPE ready_reg
       (.C(clk),
        .CE(1'b1),
        .D(ready_i_1_n_0),
        .PRE(reset),
        .Q(sccb_ready));
  LUT6 #(
    .INIT(64'hFFFFBAFF0000BA00)) 
    sioc_i_1
       (.I0(sioc_i_2_n_0),
        .I1(sioc_i_3_n_0),
        .I2(sioc_i_4_n_0),
        .I3(p_0_in),
        .I4(sioc_i_6_n_0),
        .I5(sioc),
        .O(sioc_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT2 #(
    .INIT(4'h1)) 
    sioc_i_2
       (.I0(state__0[0]),
        .I1(\FSM_sequential_state_reg[1]_0 ),
        .O(sioc_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'hB)) 
    sioc_i_3
       (.I0(state__0[2]),
        .I1(\FSM_sequential_state_reg[1]_0 ),
        .O(sioc_i_3_n_0));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'h7)) 
    sioc_i_4
       (.I0(\quarter_cnt_reg_n_0_[1] ),
        .I1(\quarter_cnt_reg_n_0_[0] ),
        .O(sioc_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT4 #(
    .INIT(16'h5554)) 
    sioc_i_5
       (.I0(\clk_cnt[2]_i_2_n_0 ),
        .I1(clk_cnt[1]),
        .I2(clk_cnt[0]),
        .I3(clk_cnt[2]),
        .O(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT5 #(
    .INIT(32'hDDCFC8CE)) 
    sioc_i_6
       (.I0(\FSM_sequential_state_reg[1]_0 ),
        .I1(state__0[2]),
        .I2(\quarter_cnt_reg_n_0_[1] ),
        .I3(\quarter_cnt_reg_n_0_[0] ),
        .I4(state__0[0]),
        .O(sioc_i_6_n_0));
  FDPE sioc_reg
       (.C(clk),
        .CE(1'b1),
        .D(sioc_i_1_n_0),
        .PRE(reset),
        .Q(sioc));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT2 #(
    .INIT(4'h8)) 
    siod_INST_0
       (.I0(siod_out_reg_n_0),
        .I1(siod_oe_reg_n_0),
        .O(siod));
  LUT6 #(
    .INIT(64'hFFFF5DFF00005D00)) 
    siod_oe_i_1
       (.I0(\FSM_sequential_state_reg[1]_0 ),
        .I1(\quarter_cnt_reg_n_0_[1] ),
        .I2(state__0[2]),
        .I3(p_0_in),
        .I4(siod_oe_i_2_n_0),
        .I5(siod_oe_reg_n_0),
        .O(siod_oe_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT5 #(
    .INIT(32'hFFFF6FF0)) 
    siod_oe_i_2
       (.I0(\quarter_cnt_reg_n_0_[1] ),
        .I1(\quarter_cnt_reg_n_0_[0] ),
        .I2(state__0[0]),
        .I3(\FSM_sequential_state_reg[1]_0 ),
        .I4(state__0[2]),
        .O(siod_oe_i_2_n_0));
  FDPE siod_oe_reg
       (.C(clk),
        .CE(1'b1),
        .D(siod_oe_i_1_n_0),
        .PRE(reset),
        .Q(siod_oe_reg_n_0));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'hFB08)) 
    siod_out_i_1
       (.I0(siod_out),
        .I1(p_0_in),
        .I2(siod_out_i_3_n_0),
        .I3(siod_out_reg_n_0),
        .O(siod_out_i_1_n_0));
  LUT6 #(
    .INIT(64'h7077707070777077)) 
    siod_out_i_2
       (.I0(state__0[0]),
        .I1(\quarter_cnt_reg_n_0_[0] ),
        .I2(siod_out_i_4_n_0),
        .I3(\FSM_sequential_state_reg[1]_0 ),
        .I4(\quarter_cnt_reg_n_0_[1] ),
        .I5(state__0[2]),
        .O(siod_out));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT5 #(
    .INIT(32'hFFFEEEC0)) 
    siod_out_i_3
       (.I0(\quarter_cnt_reg_n_0_[0] ),
        .I1(state__0[0]),
        .I2(\quarter_cnt_reg_n_0_[1] ),
        .I3(state__0[2]),
        .I4(\FSM_sequential_state_reg[1]_0 ),
        .O(siod_out_i_3_n_0));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    siod_out_i_4
       (.I0(id_shift[7]),
        .I1(\phase_cnt_reg_n_0_[0] ),
        .I2(\addr_shift_reg_n_0_[7] ),
        .I3(\phase_cnt_reg_n_0_[1] ),
        .I4(\data_shift_reg_n_0_[7] ),
        .I5(state__0[2]),
        .O(siod_out_i_4_n_0));
  FDPE siod_out_reg
       (.C(clk),
        .CE(1'b1),
        .D(siod_out_i_1_n_0),
        .PRE(reset),
        .Q(siod_out_reg_n_0));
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
