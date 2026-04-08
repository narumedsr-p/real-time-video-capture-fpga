-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Wed Apr  8 13:25:07 2026
-- Host        : LAPTOP-L8V7HB55 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               d:/Chula/hwsyn/Project/real-time-video-capture-fpga/real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ip/ov7670_top_ov7670_config_0_0/ov7670_top_ov7670_config_0_0_sim_netlist.vhdl
-- Design      : ov7670_top_ov7670_config_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ov7670_top_ov7670_config_0_0_ov7670_config_master is
  port (
    \rom_addr_reg[7]_0\ : out STD_LOGIC_VECTOR ( 1 downto 0 );
    sccb_start : out STD_LOGIC;
    config_done : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 0 to 0 );
    \FSM_sequential_state_reg[1]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \rom_addr_reg[0]_0\ : out STD_LOGIC;
    \rom_addr_reg[0]_1\ : out STD_LOGIC;
    \rom_addr_reg[0]_2\ : out STD_LOGIC;
    \rom_addr_reg[0]_3\ : out STD_LOGIC;
    \rom_addr_reg[0]_4\ : out STD_LOGIC;
    \rom_addr_reg[0]_5\ : out STD_LOGIC;
    \rom_addr_reg[0]_6\ : out STD_LOGIC;
    \rom_addr_reg[0]_7\ : out STD_LOGIC;
    \rom_addr_reg[0]_8\ : out STD_LOGIC;
    \rom_addr_reg[0]_9\ : out STD_LOGIC;
    \rom_addr_reg[0]_10\ : out STD_LOGIC;
    \rom_addr_reg[0]_11\ : out STD_LOGIC;
    \rom_addr_reg[0]_12\ : out STD_LOGIC;
    \rom_addr_reg[0]_13\ : out STD_LOGIC;
    \rom_addr_reg[0]_14\ : out STD_LOGIC;
    \rom_addr_reg[0]_15\ : out STD_LOGIC;
    \rom_addr_reg[0]_16\ : out STD_LOGIC;
    \rom_addr_reg[0]_17\ : out STD_LOGIC;
    \rom_addr_reg[0]_18\ : out STD_LOGIC;
    \rom_addr_reg[0]_19\ : out STD_LOGIC;
    \rom_addr_reg[0]_20\ : out STD_LOGIC;
    \rom_addr_reg[0]_21\ : out STD_LOGIC;
    \rom_addr_reg[0]_22\ : out STD_LOGIC;
    \rom_addr_reg[0]_23\ : out STD_LOGIC;
    \rom_addr_reg[0]_24\ : out STD_LOGIC;
    \rom_addr_reg[0]_25\ : out STD_LOGIC;
    \rom_addr_reg[0]_26\ : out STD_LOGIC;
    \rom_addr_reg[1]_0\ : out STD_LOGIC;
    clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    \state__0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    sccb_ready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of ov7670_top_ov7670_config_0_0_ov7670_config_master : entity is "ov7670_config_master";
end ov7670_top_ov7670_config_0_0_ov7670_config_master;

architecture STRUCTURE of ov7670_top_ov7670_config_0_0_ov7670_config_master is
  signal \FSM_onehot_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[3]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[3]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[3]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[3]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[3]_i_5_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[3]_i_6_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[3]_i_7_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[0]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[1]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[2]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[3]\ : STD_LOGIC;
  signal \^config_done\ : STD_LOGIC;
  signal delay_cnt : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \delay_cnt0_carry__0_n_0\ : STD_LOGIC;
  signal \delay_cnt0_carry__0_n_1\ : STD_LOGIC;
  signal \delay_cnt0_carry__0_n_2\ : STD_LOGIC;
  signal \delay_cnt0_carry__0_n_3\ : STD_LOGIC;
  signal \delay_cnt0_carry__1_n_0\ : STD_LOGIC;
  signal \delay_cnt0_carry__1_n_1\ : STD_LOGIC;
  signal \delay_cnt0_carry__1_n_2\ : STD_LOGIC;
  signal \delay_cnt0_carry__1_n_3\ : STD_LOGIC;
  signal \delay_cnt0_carry__2_n_0\ : STD_LOGIC;
  signal \delay_cnt0_carry__2_n_1\ : STD_LOGIC;
  signal \delay_cnt0_carry__2_n_2\ : STD_LOGIC;
  signal \delay_cnt0_carry__2_n_3\ : STD_LOGIC;
  signal \delay_cnt0_carry__3_n_2\ : STD_LOGIC;
  signal \delay_cnt0_carry__3_n_3\ : STD_LOGIC;
  signal delay_cnt0_carry_n_0 : STD_LOGIC;
  signal delay_cnt0_carry_n_1 : STD_LOGIC;
  signal delay_cnt0_carry_n_2 : STD_LOGIC;
  signal delay_cnt0_carry_n_3 : STD_LOGIC;
  signal \delay_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[10]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[11]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[12]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[13]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[14]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[15]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[16]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[17]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[18]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[19]_i_2_n_0\ : STD_LOGIC;
  signal \delay_cnt[19]_i_3_n_0\ : STD_LOGIC;
  signal \delay_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[2]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[3]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[4]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[5]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[6]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[7]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[8]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt[9]_i_1_n_0\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[10]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[11]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[12]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[13]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[14]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[15]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[16]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[17]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[18]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[19]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[3]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[4]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[5]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[6]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[7]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[8]\ : STD_LOGIC;
  signal \delay_cnt_reg_n_0_[9]\ : STD_LOGIC;
  signal done_i_1_n_0 : STD_LOGIC;
  signal g0_b0_n_0 : STD_LOGIC;
  signal g0_b8_n_0 : STD_LOGIC;
  signal g1_b0_n_0 : STD_LOGIC;
  signal g1_b8_n_0 : STD_LOGIC;
  signal in5 : STD_LOGIC_VECTOR ( 19 downto 1 );
  signal p_0_in : STD_LOGIC_VECTOR ( 7 to 7 );
  signal rom_addr : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal \rom_addr[0]_i_1_n_0\ : STD_LOGIC;
  signal \rom_addr[1]_i_1_n_0\ : STD_LOGIC;
  signal \rom_addr[2]_i_1_n_0\ : STD_LOGIC;
  signal \rom_addr[3]_i_1_n_0\ : STD_LOGIC;
  signal \rom_addr[4]_i_1_n_0\ : STD_LOGIC;
  signal \rom_addr[5]_i_1_n_0\ : STD_LOGIC;
  signal \rom_addr[6]_i_1_n_0\ : STD_LOGIC;
  signal \rom_addr[7]_i_1_n_0\ : STD_LOGIC;
  signal \rom_addr[7]_i_3_n_0\ : STD_LOGIC;
  signal \^rom_addr_reg[7]_0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^sccb_start\ : STD_LOGIC;
  signal sccb_start_i_1_n_0 : STD_LOGIC;
  signal \NLW_delay_cnt0_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_delay_cnt0_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[0]\ : label is "START:0010,WAIT:0100,IDLE:0001,DONE:1000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[1]\ : label is "START:0010,WAIT:0100,IDLE:0001,DONE:1000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[2]\ : label is "START:0010,WAIT:0100,IDLE:0001,DONE:1000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[3]\ : label is "START:0010,WAIT:0100,IDLE:0001,DONE:1000";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of delay_cnt0_carry : label is 35;
  attribute ADDER_THRESHOLD of \delay_cnt0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \delay_cnt0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \delay_cnt0_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \delay_cnt0_carry__3\ : label is 35;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \delay_cnt[0]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \delay_cnt[10]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \delay_cnt[11]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \delay_cnt[12]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \delay_cnt[13]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \delay_cnt[14]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \delay_cnt[15]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \delay_cnt[16]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \delay_cnt[17]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \delay_cnt[18]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \delay_cnt[19]_i_2\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \delay_cnt[19]_i_3\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \delay_cnt[1]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \delay_cnt[2]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \delay_cnt[3]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \delay_cnt[4]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \delay_cnt[5]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \delay_cnt[6]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \delay_cnt[7]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \delay_cnt[8]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \delay_cnt[9]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \rom_addr[1]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \rom_addr[2]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \rom_addr[3]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \rom_addr[4]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \rom_addr[6]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \rom_addr[7]_i_2\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \rom_addr[7]_i_3\ : label is "soft_lutpair0";
begin
  config_done <= \^config_done\;
  \rom_addr_reg[7]_0\(1 downto 0) <= \^rom_addr_reg[7]_0\(1 downto 0);
  sccb_start <= \^sccb_start\;
\FSM_onehot_state[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAAAAAA2A"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[2]\,
      I1 => rom_addr(0),
      I2 => rom_addr(3),
      I3 => \^rom_addr_reg[7]_0\(1),
      I4 => rom_addr(1),
      I5 => \FSM_onehot_state[3]_i_4_n_0\,
      O => \FSM_onehot_state[0]_i_1_n_0\
    );
\FSM_onehot_state[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF080"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => \FSM_onehot_state[3]_i_3_n_0\,
      I2 => sccb_ready,
      I3 => \FSM_onehot_state_reg_n_0_[2]\,
      I4 => \FSM_onehot_state_reg_n_0_[1]\,
      O => \FSM_onehot_state[3]_i_1_n_0\
    );
\FSM_onehot_state[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0100000000000000"
    )
        port map (
      I0 => \FSM_onehot_state[3]_i_4_n_0\,
      I1 => rom_addr(1),
      I2 => \^rom_addr_reg[7]_0\(1),
      I3 => rom_addr(3),
      I4 => rom_addr(0),
      I5 => \FSM_onehot_state_reg_n_0_[2]\,
      O => \FSM_onehot_state[3]_i_2_n_0\
    );
\FSM_onehot_state[3]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FF8A"
    )
        port map (
      I0 => \delay_cnt_reg_n_0_[14]\,
      I1 => \FSM_onehot_state[3]_i_5_n_0\,
      I2 => \FSM_onehot_state[3]_i_6_n_0\,
      I3 => \delay_cnt_reg_n_0_[15]\,
      I4 => \FSM_onehot_state[3]_i_7_n_0\,
      O => \FSM_onehot_state[3]_i_3_n_0\
    );
\FSM_onehot_state[3]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFEF"
    )
        port map (
      I0 => rom_addr(4),
      I1 => rom_addr(5),
      I2 => rom_addr(2),
      I3 => \^rom_addr_reg[7]_0\(0),
      O => \FSM_onehot_state[3]_i_4_n_0\
    );
\FSM_onehot_state[3]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \delay_cnt_reg_n_0_[10]\,
      I1 => \delay_cnt_reg_n_0_[13]\,
      I2 => \delay_cnt_reg_n_0_[11]\,
      I3 => \delay_cnt_reg_n_0_[12]\,
      O => \FSM_onehot_state[3]_i_5_n_0\
    );
\FSM_onehot_state[3]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5557"
    )
        port map (
      I0 => \delay_cnt_reg_n_0_[9]\,
      I1 => \delay_cnt_reg_n_0_[7]\,
      I2 => \delay_cnt_reg_n_0_[6]\,
      I3 => \delay_cnt_reg_n_0_[8]\,
      O => \FSM_onehot_state[3]_i_6_n_0\
    );
\FSM_onehot_state[3]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \delay_cnt_reg_n_0_[16]\,
      I1 => \delay_cnt_reg_n_0_[19]\,
      I2 => \delay_cnt_reg_n_0_[17]\,
      I3 => \delay_cnt_reg_n_0_[18]\,
      O => \FSM_onehot_state[3]_i_7_n_0\
    );
\FSM_onehot_state_reg[0]\: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => \FSM_onehot_state[3]_i_1_n_0\,
      D => \FSM_onehot_state[0]_i_1_n_0\,
      PRE => reset,
      Q => \FSM_onehot_state_reg_n_0_[0]\
    );
\FSM_onehot_state_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_onehot_state[3]_i_1_n_0\,
      CLR => reset,
      D => \FSM_onehot_state_reg_n_0_[0]\,
      Q => \FSM_onehot_state_reg_n_0_[1]\
    );
\FSM_onehot_state_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_onehot_state[3]_i_1_n_0\,
      CLR => reset,
      D => \FSM_onehot_state_reg_n_0_[1]\,
      Q => \FSM_onehot_state_reg_n_0_[2]\
    );
\FSM_onehot_state_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_onehot_state[3]_i_1_n_0\,
      CLR => reset,
      D => \FSM_onehot_state[3]_i_2_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[3]\
    );
\addr_shift[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55554540"
    )
        port map (
      I0 => \state__0\(0),
      I1 => g1_b8_n_0,
      I2 => \^rom_addr_reg[7]_0\(0),
      I3 => g0_b8_n_0,
      I4 => \^rom_addr_reg[7]_0\(1),
      O => \FSM_sequential_state_reg[1]\(0)
    );
\data_shift[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55554540"
    )
        port map (
      I0 => \state__0\(0),
      I1 => g1_b0_n_0,
      I2 => \^rom_addr_reg[7]_0\(0),
      I3 => g0_b0_n_0,
      I4 => \^rom_addr_reg[7]_0\(1),
      O => D(0)
    );
delay_cnt0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => delay_cnt0_carry_n_0,
      CO(2) => delay_cnt0_carry_n_1,
      CO(1) => delay_cnt0_carry_n_2,
      CO(0) => delay_cnt0_carry_n_3,
      CYINIT => \delay_cnt_reg_n_0_[0]\,
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in5(4 downto 1),
      S(3) => \delay_cnt_reg_n_0_[4]\,
      S(2) => \delay_cnt_reg_n_0_[3]\,
      S(1) => \delay_cnt_reg_n_0_[2]\,
      S(0) => \delay_cnt_reg_n_0_[1]\
    );
\delay_cnt0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => delay_cnt0_carry_n_0,
      CO(3) => \delay_cnt0_carry__0_n_0\,
      CO(2) => \delay_cnt0_carry__0_n_1\,
      CO(1) => \delay_cnt0_carry__0_n_2\,
      CO(0) => \delay_cnt0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in5(8 downto 5),
      S(3) => \delay_cnt_reg_n_0_[8]\,
      S(2) => \delay_cnt_reg_n_0_[7]\,
      S(1) => \delay_cnt_reg_n_0_[6]\,
      S(0) => \delay_cnt_reg_n_0_[5]\
    );
\delay_cnt0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \delay_cnt0_carry__0_n_0\,
      CO(3) => \delay_cnt0_carry__1_n_0\,
      CO(2) => \delay_cnt0_carry__1_n_1\,
      CO(1) => \delay_cnt0_carry__1_n_2\,
      CO(0) => \delay_cnt0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in5(12 downto 9),
      S(3) => \delay_cnt_reg_n_0_[12]\,
      S(2) => \delay_cnt_reg_n_0_[11]\,
      S(1) => \delay_cnt_reg_n_0_[10]\,
      S(0) => \delay_cnt_reg_n_0_[9]\
    );
\delay_cnt0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \delay_cnt0_carry__1_n_0\,
      CO(3) => \delay_cnt0_carry__2_n_0\,
      CO(2) => \delay_cnt0_carry__2_n_1\,
      CO(1) => \delay_cnt0_carry__2_n_2\,
      CO(0) => \delay_cnt0_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in5(16 downto 13),
      S(3) => \delay_cnt_reg_n_0_[16]\,
      S(2) => \delay_cnt_reg_n_0_[15]\,
      S(1) => \delay_cnt_reg_n_0_[14]\,
      S(0) => \delay_cnt_reg_n_0_[13]\
    );
\delay_cnt0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \delay_cnt0_carry__2_n_0\,
      CO(3 downto 2) => \NLW_delay_cnt0_carry__3_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \delay_cnt0_carry__3_n_2\,
      CO(0) => \delay_cnt0_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_delay_cnt0_carry__3_O_UNCONNECTED\(3),
      O(2 downto 0) => in5(19 downto 17),
      S(3) => '0',
      S(2) => \delay_cnt_reg_n_0_[19]\,
      S(1) => \delay_cnt_reg_n_0_[18]\,
      S(0) => \delay_cnt_reg_n_0_[17]\
    );
\delay_cnt[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => \delay_cnt_reg_n_0_[0]\,
      O => \delay_cnt[0]_i_1_n_0\
    );
\delay_cnt[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEEE"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => in5(10),
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \delay_cnt[10]_i_1_n_0\
    );
\delay_cnt[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEEE"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => in5(11),
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \delay_cnt[11]_i_1_n_0\
    );
\delay_cnt[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => in5(12),
      O => \delay_cnt[12]_i_1_n_0\
    );
\delay_cnt[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEEE"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => in5(13),
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \delay_cnt[13]_i_1_n_0\
    );
\delay_cnt[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => in5(14),
      O => \delay_cnt[14]_i_1_n_0\
    );
\delay_cnt[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => in5(15),
      O => \delay_cnt[15]_i_1_n_0\
    );
\delay_cnt[16]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEEE"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => in5(16),
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \delay_cnt[16]_i_1_n_0\
    );
\delay_cnt[17]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEEE"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => in5(17),
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \delay_cnt[17]_i_1_n_0\
    );
\delay_cnt[18]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEEE"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => in5(18),
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \delay_cnt[18]_i_1_n_0\
    );
\delay_cnt[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8808FFFF88088808"
    )
        port map (
      I0 => sccb_ready,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => \delay_cnt[19]_i_3_n_0\,
      I3 => \FSM_onehot_state[3]_i_4_n_0\,
      I4 => \FSM_onehot_state[3]_i_3_n_0\,
      I5 => \FSM_onehot_state_reg_n_0_[0]\,
      O => delay_cnt(0)
    );
\delay_cnt[19]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEEE"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => in5(19),
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \delay_cnt[19]_i_2_n_0\
    );
\delay_cnt[19]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1000"
    )
        port map (
      I0 => rom_addr(1),
      I1 => \^rom_addr_reg[7]_0\(1),
      I2 => rom_addr(3),
      I3 => rom_addr(0),
      O => \delay_cnt[19]_i_3_n_0\
    );
\delay_cnt[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => in5(1),
      O => \delay_cnt[1]_i_1_n_0\
    );
\delay_cnt[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => in5(2),
      O => \delay_cnt[2]_i_1_n_0\
    );
\delay_cnt[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEEE"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => in5(3),
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \delay_cnt[3]_i_1_n_0\
    );
\delay_cnt[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEEE"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => in5(4),
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \delay_cnt[4]_i_1_n_0\
    );
\delay_cnt[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEEE"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => in5(5),
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \delay_cnt[5]_i_1_n_0\
    );
\delay_cnt[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => in5(6),
      O => \delay_cnt[6]_i_1_n_0\
    );
\delay_cnt[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEEE"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => in5(7),
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \delay_cnt[7]_i_1_n_0\
    );
\delay_cnt[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => in5(8),
      O => \delay_cnt[8]_i_1_n_0\
    );
\delay_cnt[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEEE"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => in5(9),
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \delay_cnt[9]_i_1_n_0\
    );
\delay_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[0]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[0]\
    );
\delay_cnt_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[10]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[10]\
    );
\delay_cnt_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[11]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[11]\
    );
\delay_cnt_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[12]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[12]\
    );
\delay_cnt_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[13]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[13]\
    );
\delay_cnt_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[14]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[14]\
    );
\delay_cnt_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[15]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[15]\
    );
\delay_cnt_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[16]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[16]\
    );
\delay_cnt_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[17]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[17]\
    );
\delay_cnt_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[18]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[18]\
    );
\delay_cnt_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[19]_i_2_n_0\,
      Q => \delay_cnt_reg_n_0_[19]\
    );
\delay_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[1]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[1]\
    );
\delay_cnt_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[2]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[2]\
    );
\delay_cnt_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[3]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[3]\
    );
\delay_cnt_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[4]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[4]\
    );
\delay_cnt_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[5]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[5]\
    );
\delay_cnt_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[6]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[6]\
    );
\delay_cnt_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[7]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[7]\
    );
\delay_cnt_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[8]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[8]\
    );
\delay_cnt_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => delay_cnt(0),
      CLR => reset,
      D => \delay_cnt[9]_i_1_n_0\,
      Q => \delay_cnt_reg_n_0_[9]\
    );
done_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => \^config_done\,
      O => done_i_1_n_0
    );
done_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => reset,
      D => done_i_1_n_0,
      Q => \^config_done\
    );
g0_b0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F02D141805606C08"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => g0_b0_n_0
    );
g0_b1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A02F2A4504214C20"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_0\
    );
g0_b10: unisim.vcomponents.LUT6
    generic map(
      INIT => X"DC1E1E002B068672"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_8\
    );
g0_b11: unisim.vcomponents.LUT6
    generic map(
      INIT => X"24601F801B6B0532"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_9\
    );
g0_b12: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A801FBFEE7FFB2F"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_10\
    );
g0_b13: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0001FFFFC120122"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_11\
    );
g0_b14: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00001FBC3001FC82"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_12\
    );
g0_b15: unisim.vcomponents.LUT6
    generic map(
      INIT => X"307FE043C0000002"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_13\
    );
g0_b2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"703B2609C06DE114"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_1\
    );
g0_b3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"08499A258C692220"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_2\
    );
g0_b4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C8222F3C080D2EA6"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_3\
    );
g0_b5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80CC34AC1848EC02"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_4\
    );
g0_b6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"04F0382009028082"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_5\
    );
g0_b7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"40FFC0224003CC83"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_6\
    );
g0_b8: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B4D5552A95A6540A"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => g0_b8_n_0
    );
g0_b9: unisim.vcomponents.LUT6
    generic map(
      INIT => X"209999F307D46527"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_7\
    );
g1_b0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFF209"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => g1_b0_n_0
    );
g1_b1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFF409"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_14\
    );
g1_b10: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFF433"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_21\
    );
g1_b11: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFF5C2"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_22\
    );
g1_b12: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFF202"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_23\
    );
g1_b13: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFF1FD"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_24\
    );
g1_b14: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFF800"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_25\
    );
g1_b15: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFF5FE"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_26\
    );
g1_b2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFD0"
    )
        port map (
      I0 => rom_addr(1),
      I1 => rom_addr(2),
      I2 => rom_addr(3),
      I3 => rom_addr(4),
      I4 => rom_addr(5),
      O => \rom_addr_reg[1]_0\
    );
g1_b3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFF836"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_15\
    );
g1_b4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFF1F2"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_16\
    );
g1_b5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFF247"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_17\
    );
g1_b6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFF277"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_18\
    );
g1_b7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFF3F1"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_19\
    );
g1_b8: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFF2AA"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => g1_b8_n_0
    );
g1_b9: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFB33"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(5),
      O => \rom_addr_reg[0]_20\
    );
\rom_addr[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rom_addr(0),
      O => \rom_addr[0]_i_1_n_0\
    );
\rom_addr[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => rom_addr(1),
      I1 => rom_addr(0),
      O => \rom_addr[1]_i_1_n_0\
    );
\rom_addr[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => rom_addr(2),
      I1 => rom_addr(1),
      I2 => rom_addr(0),
      O => \rom_addr[2]_i_1_n_0\
    );
\rom_addr[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => rom_addr(3),
      I1 => rom_addr(0),
      I2 => rom_addr(1),
      I3 => rom_addr(2),
      O => \rom_addr[3]_i_1_n_0\
    );
\rom_addr[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => rom_addr(2),
      I1 => rom_addr(1),
      I2 => rom_addr(0),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      O => \rom_addr[4]_i_1_n_0\
    );
\rom_addr[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => rom_addr(5),
      I1 => rom_addr(2),
      I2 => rom_addr(1),
      I3 => rom_addr(0),
      I4 => rom_addr(3),
      I5 => rom_addr(4),
      O => \rom_addr[5]_i_1_n_0\
    );
\rom_addr[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => \^rom_addr_reg[7]_0\(0),
      I1 => \rom_addr[7]_i_3_n_0\,
      I2 => rom_addr(5),
      O => \rom_addr[6]_i_1_n_0\
    );
\rom_addr[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8808"
    )
        port map (
      I0 => sccb_ready,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => \delay_cnt[19]_i_3_n_0\,
      I3 => \FSM_onehot_state[3]_i_4_n_0\,
      O => \rom_addr[7]_i_1_n_0\
    );
\rom_addr[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \^rom_addr_reg[7]_0\(1),
      I1 => rom_addr(5),
      I2 => \rom_addr[7]_i_3_n_0\,
      I3 => \^rom_addr_reg[7]_0\(0),
      O => p_0_in(7)
    );
\rom_addr[7]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => rom_addr(4),
      I1 => rom_addr(3),
      I2 => rom_addr(0),
      I3 => rom_addr(1),
      I4 => rom_addr(2),
      O => \rom_addr[7]_i_3_n_0\
    );
\rom_addr_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rom_addr[7]_i_1_n_0\,
      CLR => reset,
      D => \rom_addr[0]_i_1_n_0\,
      Q => rom_addr(0)
    );
\rom_addr_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rom_addr[7]_i_1_n_0\,
      CLR => reset,
      D => \rom_addr[1]_i_1_n_0\,
      Q => rom_addr(1)
    );
\rom_addr_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rom_addr[7]_i_1_n_0\,
      CLR => reset,
      D => \rom_addr[2]_i_1_n_0\,
      Q => rom_addr(2)
    );
\rom_addr_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rom_addr[7]_i_1_n_0\,
      CLR => reset,
      D => \rom_addr[3]_i_1_n_0\,
      Q => rom_addr(3)
    );
\rom_addr_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rom_addr[7]_i_1_n_0\,
      CLR => reset,
      D => \rom_addr[4]_i_1_n_0\,
      Q => rom_addr(4)
    );
\rom_addr_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rom_addr[7]_i_1_n_0\,
      CLR => reset,
      D => \rom_addr[5]_i_1_n_0\,
      Q => rom_addr(5)
    );
\rom_addr_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rom_addr[7]_i_1_n_0\,
      CLR => reset,
      D => \rom_addr[6]_i_1_n_0\,
      Q => \^rom_addr_reg[7]_0\(0)
    );
\rom_addr_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rom_addr[7]_i_1_n_0\,
      CLR => reset,
      D => p_0_in(7),
      Q => \^rom_addr_reg[7]_0\(1)
    );
sccb_start_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"DC"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[2]\,
      I1 => \FSM_onehot_state_reg_n_0_[1]\,
      I2 => \^sccb_start\,
      O => sccb_start_i_1_n_0
    );
sccb_start_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => reset,
      D => sccb_start_i_1_n_0,
      Q => \^sccb_start\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ov7670_top_ov7670_config_0_0_ov7670_rom is
  port (
    \rom_addr_reg[6]\ : out STD_LOGIC;
    \rom_addr_reg[6]_0\ : out STD_LOGIC;
    \rom_addr_reg[6]_1\ : out STD_LOGIC;
    \rom_addr_reg[6]_2\ : out STD_LOGIC;
    \rom_addr_reg[6]_3\ : out STD_LOGIC;
    \rom_addr_reg[6]_4\ : out STD_LOGIC;
    \rom_addr_reg[6]_5\ : out STD_LOGIC;
    \rom_addr_reg[6]_6\ : out STD_LOGIC;
    \rom_addr_reg[6]_7\ : out STD_LOGIC;
    \rom_addr_reg[6]_8\ : out STD_LOGIC;
    \rom_addr_reg[6]_9\ : out STD_LOGIC;
    \rom_addr_reg[6]_10\ : out STD_LOGIC;
    \rom_addr_reg[6]_11\ : out STD_LOGIC;
    \rom_addr_reg[6]_12\ : out STD_LOGIC;
    \data_shift_reg[1]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \data_shift_reg[1]_0\ : in STD_LOGIC;
    \data_shift_reg[1]_1\ : in STD_LOGIC;
    \data_shift_reg[2]\ : in STD_LOGIC;
    \data_shift_reg[2]_0\ : in STD_LOGIC;
    \data_shift_reg[3]\ : in STD_LOGIC;
    \data_shift_reg[3]_0\ : in STD_LOGIC;
    \data_shift_reg[4]\ : in STD_LOGIC;
    \data_shift_reg[4]_0\ : in STD_LOGIC;
    \data_shift_reg[5]\ : in STD_LOGIC;
    \data_shift_reg[5]_0\ : in STD_LOGIC;
    \data_shift_reg[6]\ : in STD_LOGIC;
    \data_shift_reg[6]_0\ : in STD_LOGIC;
    \data_shift_reg[7]\ : in STD_LOGIC;
    \data_shift_reg[7]_0\ : in STD_LOGIC;
    \addr_shift_reg[1]\ : in STD_LOGIC;
    \addr_shift_reg[1]_0\ : in STD_LOGIC;
    \addr_shift_reg[2]\ : in STD_LOGIC;
    \addr_shift_reg[2]_0\ : in STD_LOGIC;
    \addr_shift_reg[3]\ : in STD_LOGIC;
    \addr_shift_reg[3]_0\ : in STD_LOGIC;
    \addr_shift_reg[4]\ : in STD_LOGIC;
    \addr_shift_reg[4]_0\ : in STD_LOGIC;
    \addr_shift_reg[5]\ : in STD_LOGIC;
    \addr_shift_reg[5]_0\ : in STD_LOGIC;
    \addr_shift_reg[6]\ : in STD_LOGIC;
    \addr_shift_reg[6]_0\ : in STD_LOGIC;
    \addr_shift_reg[7]\ : in STD_LOGIC;
    \addr_shift_reg[7]_0\ : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of ov7670_top_ov7670_config_0_0_ov7670_rom : entity is "ov7670_rom";
end ov7670_top_ov7670_config_0_0_ov7670_rom;

architecture STRUCTURE of ov7670_top_ov7670_config_0_0_ov7670_rom is
begin
\addr_shift_reg[1]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \addr_shift_reg[1]\,
      I1 => \addr_shift_reg[1]_0\,
      O => \rom_addr_reg[6]_6\,
      S => \data_shift_reg[1]\(0)
    );
\addr_shift_reg[2]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \addr_shift_reg[2]\,
      I1 => \addr_shift_reg[2]_0\,
      O => \rom_addr_reg[6]_7\,
      S => \data_shift_reg[1]\(0)
    );
\addr_shift_reg[3]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \addr_shift_reg[3]\,
      I1 => \addr_shift_reg[3]_0\,
      O => \rom_addr_reg[6]_8\,
      S => \data_shift_reg[1]\(0)
    );
\addr_shift_reg[4]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \addr_shift_reg[4]\,
      I1 => \addr_shift_reg[4]_0\,
      O => \rom_addr_reg[6]_9\,
      S => \data_shift_reg[1]\(0)
    );
\addr_shift_reg[5]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \addr_shift_reg[5]\,
      I1 => \addr_shift_reg[5]_0\,
      O => \rom_addr_reg[6]_10\,
      S => \data_shift_reg[1]\(0)
    );
\addr_shift_reg[6]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \addr_shift_reg[6]\,
      I1 => \addr_shift_reg[6]_0\,
      O => \rom_addr_reg[6]_11\,
      S => \data_shift_reg[1]\(0)
    );
\addr_shift_reg[7]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \addr_shift_reg[7]\,
      I1 => \addr_shift_reg[7]_0\,
      O => \rom_addr_reg[6]_12\,
      S => \data_shift_reg[1]\(0)
    );
\data_shift_reg[1]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \data_shift_reg[1]_0\,
      I1 => \data_shift_reg[1]_1\,
      O => \rom_addr_reg[6]\,
      S => \data_shift_reg[1]\(0)
    );
\data_shift_reg[2]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \data_shift_reg[2]\,
      I1 => \data_shift_reg[2]_0\,
      O => \rom_addr_reg[6]_0\,
      S => \data_shift_reg[1]\(0)
    );
\data_shift_reg[3]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \data_shift_reg[3]\,
      I1 => \data_shift_reg[3]_0\,
      O => \rom_addr_reg[6]_1\,
      S => \data_shift_reg[1]\(0)
    );
\data_shift_reg[4]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \data_shift_reg[4]\,
      I1 => \data_shift_reg[4]_0\,
      O => \rom_addr_reg[6]_2\,
      S => \data_shift_reg[1]\(0)
    );
\data_shift_reg[5]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \data_shift_reg[5]\,
      I1 => \data_shift_reg[5]_0\,
      O => \rom_addr_reg[6]_3\,
      S => \data_shift_reg[1]\(0)
    );
\data_shift_reg[6]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \data_shift_reg[6]\,
      I1 => \data_shift_reg[6]_0\,
      O => \rom_addr_reg[6]_4\,
      S => \data_shift_reg[1]\(0)
    );
\data_shift_reg[7]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \data_shift_reg[7]\,
      I1 => \data_shift_reg[7]_0\,
      O => \rom_addr_reg[6]_5\,
      S => \data_shift_reg[1]\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ov7670_top_ov7670_config_0_0_sccb_controller is
  port (
    sccb_ready : out STD_LOGIC;
    sioc : out STD_LOGIC;
    \FSM_sequential_state_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    siod : out STD_LOGIC;
    clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    sccb_start : in STD_LOGIC;
    \data_shift_reg[1]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \data_shift_reg[1]_1\ : in STD_LOGIC;
    \data_shift_reg[2]_0\ : in STD_LOGIC;
    \data_shift_reg[3]_0\ : in STD_LOGIC;
    \data_shift_reg[4]_0\ : in STD_LOGIC;
    \data_shift_reg[5]_0\ : in STD_LOGIC;
    \data_shift_reg[6]_0\ : in STD_LOGIC;
    \data_shift_reg[7]_0\ : in STD_LOGIC;
    \addr_shift_reg[1]_0\ : in STD_LOGIC;
    \addr_shift_reg[2]_0\ : in STD_LOGIC;
    \addr_shift_reg[3]_0\ : in STD_LOGIC;
    \addr_shift_reg[4]_0\ : in STD_LOGIC;
    \addr_shift_reg[5]_0\ : in STD_LOGIC;
    \addr_shift_reg[6]_0\ : in STD_LOGIC;
    \addr_shift_reg[7]_0\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 );
    \data_shift_reg[0]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of ov7670_top_ov7670_config_0_0_sccb_controller : entity is "sccb_controller";
end ov7670_top_ov7670_config_0_0_sccb_controller;

architecture STRUCTURE of ov7670_top_ov7670_config_0_0_sccb_controller is
  signal \FSM_sequential_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_5_n_0\ : STD_LOGIC;
  signal \^fsm_sequential_state_reg[1]_0\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal addr_shift : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal \addr_shift[7]_i_1_n_0\ : STD_LOGIC;
  signal \addr_shift_reg_n_0_[0]\ : STD_LOGIC;
  signal \addr_shift_reg_n_0_[1]\ : STD_LOGIC;
  signal \addr_shift_reg_n_0_[2]\ : STD_LOGIC;
  signal \addr_shift_reg_n_0_[3]\ : STD_LOGIC;
  signal \addr_shift_reg_n_0_[4]\ : STD_LOGIC;
  signal \addr_shift_reg_n_0_[5]\ : STD_LOGIC;
  signal \addr_shift_reg_n_0_[6]\ : STD_LOGIC;
  signal \addr_shift_reg_n_0_[7]\ : STD_LOGIC;
  signal \bit_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \bit_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \bit_cnt[2]_i_1_n_0\ : STD_LOGIC;
  signal \bit_cnt[3]_i_1_n_0\ : STD_LOGIC;
  signal \bit_cnt[3]_i_2_n_0\ : STD_LOGIC;
  signal \bit_cnt[3]_i_3_n_0\ : STD_LOGIC;
  signal \bit_cnt[3]_i_4_n_0\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[3]\ : STD_LOGIC;
  signal \clk_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \clk_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \clk_cnt[2]_i_1_n_0\ : STD_LOGIC;
  signal \clk_cnt[3]_i_1_n_0\ : STD_LOGIC;
  signal \clk_cnt[4]_i_1_n_0\ : STD_LOGIC;
  signal \clk_cnt[5]_i_1_n_0\ : STD_LOGIC;
  signal \clk_cnt[6]_i_1_n_0\ : STD_LOGIC;
  signal \clk_cnt[6]_i_3_n_0\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[3]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[4]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[5]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[6]\ : STD_LOGIC;
  signal data_shift : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal \data_shift[7]_i_1_n_0\ : STD_LOGIC;
  signal \data_shift_reg_n_0_[0]\ : STD_LOGIC;
  signal \data_shift_reg_n_0_[1]\ : STD_LOGIC;
  signal \data_shift_reg_n_0_[2]\ : STD_LOGIC;
  signal \data_shift_reg_n_0_[3]\ : STD_LOGIC;
  signal \data_shift_reg_n_0_[4]\ : STD_LOGIC;
  signal \data_shift_reg_n_0_[5]\ : STD_LOGIC;
  signal \data_shift_reg_n_0_[6]\ : STD_LOGIC;
  signal \data_shift_reg_n_0_[7]\ : STD_LOGIC;
  signal id_shift : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal \id_shift[1]_i_1_n_0\ : STD_LOGIC;
  signal \id_shift[1]_i_2_n_0\ : STD_LOGIC;
  signal \id_shift[6]_i_1_n_0\ : STD_LOGIC;
  signal \id_shift[6]_i_2_n_0\ : STD_LOGIC;
  signal \id_shift[7]_i_1_n_0\ : STD_LOGIC;
  signal \id_shift[7]_i_2_n_0\ : STD_LOGIC;
  signal \id_shift[7]_i_3_n_0\ : STD_LOGIC;
  signal \id_shift[7]_i_4_n_0\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal \phase_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \phase_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \phase_cnt[1]_i_2_n_0\ : STD_LOGIC;
  signal \phase_cnt[1]_i_3_n_0\ : STD_LOGIC;
  signal \phase_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \phase_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \quarter_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \quarter_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \quarter_cnt[1]_i_2_n_0\ : STD_LOGIC;
  signal \quarter_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \quarter_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal ready_i_1_n_0 : STD_LOGIC;
  signal \^sccb_ready\ : STD_LOGIC;
  signal \^sioc\ : STD_LOGIC;
  signal sioc3_out : STD_LOGIC;
  signal sioc_i_1_n_0 : STD_LOGIC;
  signal sioc_i_2_n_0 : STD_LOGIC;
  signal siod_oe_i_1_n_0 : STD_LOGIC;
  signal siod_oe_i_2_n_0 : STD_LOGIC;
  signal siod_oe_reg_n_0 : STD_LOGIC;
  signal siod_out_i_1_n_0 : STD_LOGIC;
  signal siod_out_i_2_n_0 : STD_LOGIC;
  signal siod_out_i_3_n_0 : STD_LOGIC;
  signal siod_out_i_4_n_0 : STD_LOGIC;
  signal siod_out_reg_n_0 : STD_LOGIC;
  signal \state__0\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_3\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_4\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_5\ : label is "soft_lutpair20";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "IDLE:000,START:001,ACK:011,WAIT:101,SEND:010,STOP:100";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "IDLE:000,START:001,ACK:011,WAIT:101,SEND:010,STOP:100";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[2]\ : label is "IDLE:000,START:001,ACK:011,WAIT:101,SEND:010,STOP:100";
  attribute SOFT_HLUTNM of \bit_cnt[1]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \bit_cnt[2]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \bit_cnt[3]_i_3\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \clk_cnt[0]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \clk_cnt[1]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \clk_cnt[2]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \clk_cnt[3]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \clk_cnt[5]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \clk_cnt[6]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \data_shift[1]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \id_shift[1]_i_2\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \id_shift[7]_i_3\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \phase_cnt[0]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \phase_cnt[1]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \phase_cnt[1]_i_3\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \quarter_cnt[1]_i_2\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of siod_oe_i_2 : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of siod_out_i_3 : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of siod_out_i_4 : label is "soft_lutpair16";
begin
  \FSM_sequential_state_reg[1]_0\(0) <= \^fsm_sequential_state_reg[1]_0\(0);
  sccb_ready <= \^sccb_ready\;
  sioc <= \^sioc\;
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0F70"
    )
        port map (
      I0 => \^fsm_sequential_state_reg[1]_0\(0),
      I1 => \state__0\(2),
      I2 => \FSM_sequential_state[2]_i_2_n_0\,
      I3 => \state__0\(0),
      O => \FSM_sequential_state[0]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3313FFFF22220000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \state__0\(2),
      I2 => \phase_cnt_reg_n_0_[1]\,
      I3 => \phase_cnt_reg_n_0_[0]\,
      I4 => \FSM_sequential_state[2]_i_2_n_0\,
      I5 => \^fsm_sequential_state_reg[1]_0\(0),
      O => \FSM_sequential_state[1]_i_1_n_0\
    );
\FSM_sequential_state[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000FFFFF20000000"
    )
        port map (
      I0 => \phase_cnt_reg_n_0_[1]\,
      I1 => \phase_cnt_reg_n_0_[0]\,
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \state__0\(0),
      I4 => \FSM_sequential_state[2]_i_2_n_0\,
      I5 => \state__0\(2),
      O => \FSM_sequential_state[2]_i_1_n_0\
    );
\FSM_sequential_state[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000020AAAAAAAAAA"
    )
        port map (
      I0 => p_0_in,
      I1 => \FSM_sequential_state[2]_i_3_n_0\,
      I2 => \FSM_sequential_state[2]_i_4_n_0\,
      I3 => \FSM_sequential_state[2]_i_5_n_0\,
      I4 => sioc_i_2_n_0,
      I5 => \quarter_cnt[1]_i_2_n_0\,
      O => \FSM_sequential_state[2]_i_2_n_0\
    );
\FSM_sequential_state[2]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FB"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \^fsm_sequential_state_reg[1]_0\(0),
      I2 => \state__0\(2),
      O => \FSM_sequential_state[2]_i_3_n_0\
    );
\FSM_sequential_state[2]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[3]\,
      I1 => \bit_cnt_reg_n_0_[2]\,
      I2 => \bit_cnt_reg_n_0_[1]\,
      I3 => \bit_cnt_reg_n_0_[0]\,
      O => \FSM_sequential_state[2]_i_4_n_0\
    );
\FSM_sequential_state[2]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \^fsm_sequential_state_reg[1]_0\(0),
      I2 => \state__0\(2),
      O => \FSM_sequential_state[2]_i_5_n_0\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => reset,
      D => \FSM_sequential_state[0]_i_1_n_0\,
      Q => \state__0\(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => reset,
      D => \FSM_sequential_state[1]_i_1_n_0\,
      Q => \^fsm_sequential_state_reg[1]_0\(0)
    );
\FSM_sequential_state_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => reset,
      D => \FSM_sequential_state[2]_i_1_n_0\,
      Q => \state__0\(2)
    );
\addr_shift[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2F2F2F20"
    )
        port map (
      I0 => \addr_shift_reg_n_0_[0]\,
      I1 => \state__0\(2),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \data_shift_reg[1]_0\(0),
      I4 => \addr_shift_reg[1]_0\,
      O => addr_shift(1)
    );
\addr_shift[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2F2F2F20"
    )
        port map (
      I0 => \addr_shift_reg_n_0_[1]\,
      I1 => \state__0\(2),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \data_shift_reg[1]_0\(0),
      I4 => \addr_shift_reg[2]_0\,
      O => addr_shift(2)
    );
\addr_shift[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2F2F2F20"
    )
        port map (
      I0 => \addr_shift_reg_n_0_[2]\,
      I1 => \state__0\(2),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \data_shift_reg[1]_0\(0),
      I4 => \addr_shift_reg[3]_0\,
      O => addr_shift(3)
    );
\addr_shift[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2F2F2F20"
    )
        port map (
      I0 => \addr_shift_reg_n_0_[3]\,
      I1 => \state__0\(2),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \data_shift_reg[1]_0\(0),
      I4 => \addr_shift_reg[4]_0\,
      O => addr_shift(4)
    );
\addr_shift[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2F2F2F20"
    )
        port map (
      I0 => \addr_shift_reg_n_0_[4]\,
      I1 => \state__0\(2),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \data_shift_reg[1]_0\(0),
      I4 => \addr_shift_reg[5]_0\,
      O => addr_shift(5)
    );
\addr_shift[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2F2F2F20"
    )
        port map (
      I0 => \addr_shift_reg_n_0_[5]\,
      I1 => \state__0\(2),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \data_shift_reg[1]_0\(0),
      I4 => \addr_shift_reg[6]_0\,
      O => addr_shift(6)
    );
\addr_shift[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000040044444444"
    )
        port map (
      I0 => reset,
      I1 => p_0_in,
      I2 => \bit_cnt[3]_i_4_n_0\,
      I3 => \phase_cnt_reg_n_0_[0]\,
      I4 => \phase_cnt_reg_n_0_[1]\,
      I5 => \quarter_cnt[1]_i_2_n_0\,
      O => \addr_shift[7]_i_1_n_0\
    );
\addr_shift[7]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2F2F2F20"
    )
        port map (
      I0 => \addr_shift_reg_n_0_[6]\,
      I1 => \state__0\(2),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \data_shift_reg[1]_0\(0),
      I4 => \addr_shift_reg[7]_0\,
      O => addr_shift(7)
    );
\addr_shift_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \addr_shift[7]_i_1_n_0\,
      D => D(0),
      Q => \addr_shift_reg_n_0_[0]\,
      R => '0'
    );
\addr_shift_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \addr_shift[7]_i_1_n_0\,
      D => addr_shift(1),
      Q => \addr_shift_reg_n_0_[1]\,
      R => '0'
    );
\addr_shift_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \addr_shift[7]_i_1_n_0\,
      D => addr_shift(2),
      Q => \addr_shift_reg_n_0_[2]\,
      R => '0'
    );
\addr_shift_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \addr_shift[7]_i_1_n_0\,
      D => addr_shift(3),
      Q => \addr_shift_reg_n_0_[3]\,
      R => '0'
    );
\addr_shift_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \addr_shift[7]_i_1_n_0\,
      D => addr_shift(4),
      Q => \addr_shift_reg_n_0_[4]\,
      R => '0'
    );
\addr_shift_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \addr_shift[7]_i_1_n_0\,
      D => addr_shift(5),
      Q => \addr_shift_reg_n_0_[5]\,
      R => '0'
    );
\addr_shift_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \addr_shift[7]_i_1_n_0\,
      D => addr_shift(6),
      Q => \addr_shift_reg_n_0_[6]\,
      R => '0'
    );
\addr_shift_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \addr_shift[7]_i_1_n_0\,
      D => addr_shift(7),
      Q => \addr_shift_reg_n_0_[7]\,
      R => '0'
    );
\bit_cnt[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[0]\,
      O => \bit_cnt[0]_i_1_n_0\
    );
\bit_cnt[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[1]\,
      I1 => \bit_cnt_reg_n_0_[0]\,
      O => \bit_cnt[1]_i_1_n_0\
    );
\bit_cnt[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[2]\,
      I1 => \bit_cnt_reg_n_0_[0]\,
      I2 => \bit_cnt_reg_n_0_[1]\,
      O => \bit_cnt[2]_i_1_n_0\
    );
\bit_cnt[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF04FF04FF040000"
    )
        port map (
      I0 => reset,
      I1 => p_0_in,
      I2 => \bit_cnt[3]_i_4_n_0\,
      I3 => \phase_cnt[1]_i_2_n_0\,
      I4 => \state__0\(0),
      I5 => \state__0\(2),
      O => \bit_cnt[3]_i_1_n_0\
    );
\bit_cnt[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AABA"
    )
        port map (
      I0 => \phase_cnt[1]_i_2_n_0\,
      I1 => \bit_cnt[3]_i_4_n_0\,
      I2 => p_0_in,
      I3 => reset,
      O => \bit_cnt[3]_i_2_n_0\
    );
\bit_cnt[3]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[3]\,
      I1 => \bit_cnt_reg_n_0_[2]\,
      I2 => \bit_cnt_reg_n_0_[1]\,
      I3 => \bit_cnt_reg_n_0_[0]\,
      O => \bit_cnt[3]_i_3_n_0\
    );
\bit_cnt[3]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFF7FFFF"
    )
        port map (
      I0 => \quarter_cnt_reg_n_0_[0]\,
      I1 => \quarter_cnt_reg_n_0_[1]\,
      I2 => \FSM_sequential_state[2]_i_4_n_0\,
      I3 => \state__0\(0),
      I4 => \^fsm_sequential_state_reg[1]_0\(0),
      I5 => \state__0\(2),
      O => \bit_cnt[3]_i_4_n_0\
    );
\bit_cnt_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bit_cnt[3]_i_2_n_0\,
      D => \bit_cnt[0]_i_1_n_0\,
      Q => \bit_cnt_reg_n_0_[0]\,
      R => \bit_cnt[3]_i_1_n_0\
    );
\bit_cnt_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bit_cnt[3]_i_2_n_0\,
      D => \bit_cnt[1]_i_1_n_0\,
      Q => \bit_cnt_reg_n_0_[1]\,
      R => \bit_cnt[3]_i_1_n_0\
    );
\bit_cnt_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bit_cnt[3]_i_2_n_0\,
      D => \bit_cnt[2]_i_1_n_0\,
      Q => \bit_cnt_reg_n_0_[2]\,
      R => \bit_cnt[3]_i_1_n_0\
    );
\bit_cnt_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bit_cnt[3]_i_2_n_0\,
      D => \bit_cnt[3]_i_3_n_0\,
      Q => \bit_cnt_reg_n_0_[3]\,
      R => \bit_cnt[3]_i_1_n_0\
    );
\clk_cnt[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[0]\,
      I1 => p_0_in,
      O => \clk_cnt[0]_i_1_n_0\
    );
\clk_cnt[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[1]\,
      I1 => \clk_cnt_reg_n_0_[0]\,
      I2 => p_0_in,
      O => \clk_cnt[1]_i_1_n_0\
    );
\clk_cnt[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1540"
    )
        port map (
      I0 => p_0_in,
      I1 => \clk_cnt_reg_n_0_[0]\,
      I2 => \clk_cnt_reg_n_0_[1]\,
      I3 => \clk_cnt_reg_n_0_[2]\,
      O => \clk_cnt[2]_i_1_n_0\
    );
\clk_cnt[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"15554000"
    )
        port map (
      I0 => p_0_in,
      I1 => \clk_cnt_reg_n_0_[1]\,
      I2 => \clk_cnt_reg_n_0_[0]\,
      I3 => \clk_cnt_reg_n_0_[2]\,
      I4 => \clk_cnt_reg_n_0_[3]\,
      O => \clk_cnt[3]_i_1_n_0\
    );
\clk_cnt[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1555555540000000"
    )
        port map (
      I0 => p_0_in,
      I1 => \clk_cnt_reg_n_0_[2]\,
      I2 => \clk_cnt_reg_n_0_[0]\,
      I3 => \clk_cnt_reg_n_0_[1]\,
      I4 => \clk_cnt_reg_n_0_[3]\,
      I5 => \clk_cnt_reg_n_0_[4]\,
      O => \clk_cnt[4]_i_1_n_0\
    );
\clk_cnt[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => \clk_cnt[6]_i_3_n_0\,
      I1 => \clk_cnt_reg_n_0_[5]\,
      I2 => p_0_in,
      O => \clk_cnt[5]_i_1_n_0\
    );
\clk_cnt[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1540"
    )
        port map (
      I0 => p_0_in,
      I1 => \clk_cnt_reg_n_0_[5]\,
      I2 => \clk_cnt[6]_i_3_n_0\,
      I3 => \clk_cnt_reg_n_0_[6]\,
      O => \clk_cnt[6]_i_1_n_0\
    );
\clk_cnt[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAA88888880"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[6]\,
      I1 => \clk_cnt_reg_n_0_[4]\,
      I2 => \clk_cnt_reg_n_0_[1]\,
      I3 => \clk_cnt_reg_n_0_[2]\,
      I4 => \clk_cnt_reg_n_0_[3]\,
      I5 => \clk_cnt_reg_n_0_[5]\,
      O => p_0_in
    );
\clk_cnt[6]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[4]\,
      I1 => \clk_cnt_reg_n_0_[3]\,
      I2 => \clk_cnt_reg_n_0_[1]\,
      I3 => \clk_cnt_reg_n_0_[0]\,
      I4 => \clk_cnt_reg_n_0_[2]\,
      O => \clk_cnt[6]_i_3_n_0\
    );
\clk_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => reset,
      D => \clk_cnt[0]_i_1_n_0\,
      Q => \clk_cnt_reg_n_0_[0]\
    );
\clk_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => reset,
      D => \clk_cnt[1]_i_1_n_0\,
      Q => \clk_cnt_reg_n_0_[1]\
    );
\clk_cnt_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => reset,
      D => \clk_cnt[2]_i_1_n_0\,
      Q => \clk_cnt_reg_n_0_[2]\
    );
\clk_cnt_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => reset,
      D => \clk_cnt[3]_i_1_n_0\,
      Q => \clk_cnt_reg_n_0_[3]\
    );
\clk_cnt_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => reset,
      D => \clk_cnt[4]_i_1_n_0\,
      Q => \clk_cnt_reg_n_0_[4]\
    );
\clk_cnt_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => reset,
      D => \clk_cnt[5]_i_1_n_0\,
      Q => \clk_cnt_reg_n_0_[5]\
    );
\clk_cnt_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => reset,
      D => \clk_cnt[6]_i_1_n_0\,
      Q => \clk_cnt_reg_n_0_[6]\
    );
\data_shift[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2F2F2F20"
    )
        port map (
      I0 => \data_shift_reg_n_0_[0]\,
      I1 => \state__0\(2),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \data_shift_reg[1]_0\(0),
      I4 => \data_shift_reg[1]_1\,
      O => data_shift(1)
    );
\data_shift[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2F2F2F20"
    )
        port map (
      I0 => \data_shift_reg_n_0_[1]\,
      I1 => \state__0\(2),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \data_shift_reg[1]_0\(0),
      I4 => \data_shift_reg[2]_0\,
      O => data_shift(2)
    );
\data_shift[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2F2F2F20"
    )
        port map (
      I0 => \data_shift_reg_n_0_[2]\,
      I1 => \state__0\(2),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \data_shift_reg[1]_0\(0),
      I4 => \data_shift_reg[3]_0\,
      O => data_shift(3)
    );
\data_shift[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2F2F2F20"
    )
        port map (
      I0 => \data_shift_reg_n_0_[3]\,
      I1 => \state__0\(2),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \data_shift_reg[1]_0\(0),
      I4 => \data_shift_reg[4]_0\,
      O => data_shift(4)
    );
\data_shift[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2F2F2F20"
    )
        port map (
      I0 => \data_shift_reg_n_0_[4]\,
      I1 => \state__0\(2),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \data_shift_reg[1]_0\(0),
      I4 => \data_shift_reg[5]_0\,
      O => data_shift(5)
    );
\data_shift[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2F2F2F20"
    )
        port map (
      I0 => \data_shift_reg_n_0_[5]\,
      I1 => \state__0\(2),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \data_shift_reg[1]_0\(0),
      I4 => \data_shift_reg[6]_0\,
      O => data_shift(6)
    );
\data_shift[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00404444"
    )
        port map (
      I0 => reset,
      I1 => p_0_in,
      I2 => \phase_cnt_reg_n_0_[1]\,
      I3 => \bit_cnt[3]_i_4_n_0\,
      I4 => \quarter_cnt[1]_i_2_n_0\,
      O => \data_shift[7]_i_1_n_0\
    );
\data_shift[7]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2F2F2F20"
    )
        port map (
      I0 => \data_shift_reg_n_0_[6]\,
      I1 => \state__0\(2),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \data_shift_reg[1]_0\(0),
      I4 => \data_shift_reg[7]_0\,
      O => data_shift(7)
    );
\data_shift_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \data_shift[7]_i_1_n_0\,
      D => \data_shift_reg[0]_0\(0),
      Q => \data_shift_reg_n_0_[0]\,
      R => '0'
    );
\data_shift_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \data_shift[7]_i_1_n_0\,
      D => data_shift(1),
      Q => \data_shift_reg_n_0_[1]\,
      R => '0'
    );
\data_shift_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \data_shift[7]_i_1_n_0\,
      D => data_shift(2),
      Q => \data_shift_reg_n_0_[2]\,
      R => '0'
    );
\data_shift_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \data_shift[7]_i_1_n_0\,
      D => data_shift(3),
      Q => \data_shift_reg_n_0_[3]\,
      R => '0'
    );
\data_shift_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \data_shift[7]_i_1_n_0\,
      D => data_shift(4),
      Q => \data_shift_reg_n_0_[4]\,
      R => '0'
    );
\data_shift_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \data_shift[7]_i_1_n_0\,
      D => data_shift(5),
      Q => \data_shift_reg_n_0_[5]\,
      R => '0'
    );
\data_shift_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \data_shift[7]_i_1_n_0\,
      D => data_shift(6),
      Q => \data_shift_reg_n_0_[6]\,
      R => '0'
    );
\data_shift_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \data_shift[7]_i_1_n_0\,
      D => data_shift(7),
      Q => \data_shift_reg_n_0_[7]\,
      R => '0'
    );
\id_shift[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFF7777700044444"
    )
        port map (
      I0 => \^fsm_sequential_state_reg[1]_0\(0),
      I1 => \id_shift[7]_i_4_n_0\,
      I2 => \bit_cnt[3]_i_4_n_0\,
      I3 => \id_shift[1]_i_2_n_0\,
      I4 => \quarter_cnt[1]_i_2_n_0\,
      I5 => id_shift(1),
      O => \id_shift[1]_i_1_n_0\
    );
\id_shift[1]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \phase_cnt_reg_n_0_[0]\,
      I1 => \phase_cnt_reg_n_0_[1]\,
      O => \id_shift[1]_i_2_n_0\
    );
\id_shift[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAA30FFAAAA"
    )
        port map (
      I0 => id_shift(6),
      I1 => \state__0\(2),
      I2 => id_shift(5),
      I3 => \^fsm_sequential_state_reg[1]_0\(0),
      I4 => \id_shift[7]_i_4_n_0\,
      I5 => \id_shift[6]_i_2_n_0\,
      O => \id_shift[6]_i_1_n_0\
    );
\id_shift[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAAAAAAA8"
    )
        port map (
      I0 => \quarter_cnt[1]_i_2_n_0\,
      I1 => \phase_cnt_reg_n_0_[0]\,
      I2 => \phase_cnt_reg_n_0_[1]\,
      I3 => sioc_i_2_n_0,
      I4 => \FSM_sequential_state[2]_i_4_n_0\,
      I5 => \FSM_sequential_state[2]_i_3_n_0\,
      O => \id_shift[6]_i_2_n_0\
    );
\id_shift[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222A00000000"
    )
        port map (
      I0 => \id_shift[7]_i_3_n_0\,
      I1 => \quarter_cnt[1]_i_2_n_0\,
      I2 => \phase_cnt_reg_n_0_[0]\,
      I3 => \phase_cnt_reg_n_0_[1]\,
      I4 => \bit_cnt[3]_i_4_n_0\,
      I5 => \id_shift[7]_i_4_n_0\,
      O => \id_shift[7]_i_1_n_0\
    );
\id_shift[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000444444444"
    )
        port map (
      I0 => reset,
      I1 => p_0_in,
      I2 => \bit_cnt[3]_i_4_n_0\,
      I3 => \phase_cnt_reg_n_0_[1]\,
      I4 => \phase_cnt_reg_n_0_[0]\,
      I5 => \quarter_cnt[1]_i_2_n_0\,
      O => \id_shift[7]_i_2_n_0\
    );
\id_shift[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \^fsm_sequential_state_reg[1]_0\(0),
      O => \id_shift[7]_i_3_n_0\
    );
\id_shift[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => p_0_in,
      I1 => reset,
      O => \id_shift[7]_i_4_n_0\
    );
\id_shift_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \id_shift[1]_i_1_n_0\,
      Q => id_shift(1),
      R => '0'
    );
\id_shift_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \id_shift[7]_i_2_n_0\,
      D => id_shift(1),
      Q => id_shift(2),
      R => \id_shift[7]_i_1_n_0\
    );
\id_shift_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \id_shift[7]_i_2_n_0\,
      D => id_shift(2),
      Q => id_shift(3),
      R => \id_shift[7]_i_1_n_0\
    );
\id_shift_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \id_shift[7]_i_2_n_0\,
      D => id_shift(3),
      Q => id_shift(4),
      R => \id_shift[7]_i_1_n_0\
    );
\id_shift_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \id_shift[7]_i_2_n_0\,
      D => id_shift(4),
      Q => id_shift(5),
      R => \id_shift[7]_i_1_n_0\
    );
\id_shift_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \id_shift[6]_i_1_n_0\,
      Q => id_shift(6),
      R => '0'
    );
\id_shift_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \id_shift[7]_i_2_n_0\,
      D => id_shift(6),
      Q => id_shift(7),
      R => \id_shift[7]_i_1_n_0\
    );
\phase_cnt[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0F20"
    )
        port map (
      I0 => \^fsm_sequential_state_reg[1]_0\(0),
      I1 => \state__0\(2),
      I2 => \phase_cnt[1]_i_2_n_0\,
      I3 => \phase_cnt_reg_n_0_[0]\,
      O => \phase_cnt[0]_i_1_n_0\
    );
\phase_cnt[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04FF0800"
    )
        port map (
      I0 => \phase_cnt_reg_n_0_[0]\,
      I1 => \^fsm_sequential_state_reg[1]_0\(0),
      I2 => \state__0\(2),
      I3 => \phase_cnt[1]_i_2_n_0\,
      I4 => \phase_cnt_reg_n_0_[1]\,
      O => \phase_cnt[1]_i_1_n_0\
    );
\phase_cnt[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0004000000000000"
    )
        port map (
      I0 => reset,
      I1 => p_0_in,
      I2 => \phase_cnt[1]_i_3_n_0\,
      I3 => \state__0\(2),
      I4 => \quarter_cnt_reg_n_0_[0]\,
      I5 => \quarter_cnt_reg_n_0_[1]\,
      O => \phase_cnt[1]_i_2_n_0\
    );
\phase_cnt[1]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"40FF"
    )
        port map (
      I0 => \phase_cnt_reg_n_0_[0]\,
      I1 => \phase_cnt_reg_n_0_[1]\,
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \state__0\(0),
      O => \phase_cnt[1]_i_3_n_0\
    );
\phase_cnt_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \phase_cnt[0]_i_1_n_0\,
      Q => \phase_cnt_reg_n_0_[0]\,
      R => '0'
    );
\phase_cnt_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \phase_cnt[1]_i_1_n_0\,
      Q => \phase_cnt_reg_n_0_[1]\,
      R => '0'
    );
\quarter_cnt[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFF5E5F0000"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(0),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => sccb_start,
      I4 => p_0_in,
      I5 => \quarter_cnt_reg_n_0_[0]\,
      O => \quarter_cnt[0]_i_1_n_0\
    );
\quarter_cnt[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0444FFFF08880000"
    )
        port map (
      I0 => \quarter_cnt_reg_n_0_[0]\,
      I1 => \quarter_cnt[1]_i_2_n_0\,
      I2 => \state__0\(2),
      I3 => \^fsm_sequential_state_reg[1]_0\(0),
      I4 => p_0_in,
      I5 => \quarter_cnt_reg_n_0_[1]\,
      O => \quarter_cnt[1]_i_1_n_0\
    );
\quarter_cnt[1]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEFF"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \state__0\(0),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => sccb_start,
      O => \quarter_cnt[1]_i_2_n_0\
    );
\quarter_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => reset,
      D => \quarter_cnt[0]_i_1_n_0\,
      Q => \quarter_cnt_reg_n_0_[0]\
    );
\quarter_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => reset,
      D => \quarter_cnt[1]_i_1_n_0\,
      Q => \quarter_cnt_reg_n_0_[1]\
    );
ready_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFF700000004"
    )
        port map (
      I0 => sccb_start,
      I1 => p_0_in,
      I2 => \state__0\(2),
      I3 => \state__0\(0),
      I4 => \^fsm_sequential_state_reg[1]_0\(0),
      I5 => \^sccb_ready\,
      O => ready_i_1_n_0
    );
ready_reg: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => ready_i_1_n_0,
      PRE => reset,
      Q => \^sccb_ready\
    );
sioc_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"202FFFFF202F0000"
    )
        port map (
      I0 => sioc_i_2_n_0,
      I1 => \state__0\(2),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => \state__0\(0),
      I4 => sioc3_out,
      I5 => \^sioc\,
      O => sioc_i_1_n_0
    );
sioc_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \quarter_cnt_reg_n_0_[1]\,
      I1 => \quarter_cnt_reg_n_0_[0]\,
      O => sioc_i_2_n_0
    );
sioc_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000AAA000202A22"
    )
        port map (
      I0 => p_0_in,
      I1 => \state__0\(0),
      I2 => \quarter_cnt_reg_n_0_[0]\,
      I3 => \quarter_cnt_reg_n_0_[1]\,
      I4 => \state__0\(2),
      I5 => \^fsm_sequential_state_reg[1]_0\(0),
      O => sioc3_out
    );
sioc_reg: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => sioc_i_1_n_0,
      PRE => reset,
      Q => \^sioc\
    );
siod_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => siod_out_reg_n_0,
      I1 => siod_oe_reg_n_0,
      O => siod
    );
siod_oe_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF4FFF00004F00"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \quarter_cnt_reg_n_0_[1]\,
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      I3 => p_0_in,
      I4 => siod_oe_i_2_n_0,
      I5 => siod_oe_reg_n_0,
      O => siod_oe_i_1_n_0
    );
siod_oe_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BEFEFEBE"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \^fsm_sequential_state_reg[1]_0\(0),
      I2 => \state__0\(0),
      I3 => \quarter_cnt_reg_n_0_[1]\,
      I4 => \quarter_cnt_reg_n_0_[0]\,
      O => siod_oe_i_2_n_0
    );
siod_oe_reg: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => siod_oe_i_1_n_0,
      PRE => reset,
      Q => siod_oe_reg_n_0
    );
siod_out_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF2F0020"
    )
        port map (
      I0 => siod_out_i_2_n_0,
      I1 => siod_out_i_3_n_0,
      I2 => p_0_in,
      I3 => siod_out_i_4_n_0,
      I4 => siod_out_reg_n_0,
      O => siod_out_i_1_n_0
    );
siod_out_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFFFC0FFCAFFCAFF"
    )
        port map (
      I0 => id_shift(7),
      I1 => \data_shift_reg_n_0_[7]\,
      I2 => \phase_cnt_reg_n_0_[1]\,
      I3 => \^fsm_sequential_state_reg[1]_0\(0),
      I4 => \addr_shift_reg_n_0_[7]\,
      I5 => \phase_cnt_reg_n_0_[0]\,
      O => siod_out_i_2_n_0
    );
siod_out_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF8F8888"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \quarter_cnt_reg_n_0_[0]\,
      I2 => \quarter_cnt_reg_n_0_[1]\,
      I3 => \^fsm_sequential_state_reg[1]_0\(0),
      I4 => \state__0\(2),
      O => siod_out_i_3_n_0
    );
siod_out_i_4: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEAFEE0"
    )
        port map (
      I0 => \state__0\(2),
      I1 => \quarter_cnt_reg_n_0_[1]\,
      I2 => \state__0\(0),
      I3 => \^fsm_sequential_state_reg[1]_0\(0),
      I4 => \quarter_cnt_reg_n_0_[0]\,
      O => siod_out_i_4_n_0
    );
siod_out_reg: unisim.vcomponents.FDPE
     port map (
      C => clk,
      CE => '1',
      D => siod_out_i_1_n_0,
      PRE => reset,
      Q => siod_out_reg_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ov7670_top_ov7670_config_0_0_ov7670_config is
  port (
    siod : out STD_LOGIC;
    sioc : out STD_LOGIC;
    config_done : out STD_LOGIC;
    reset : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of ov7670_top_ov7670_config_0_0_ov7670_config : entity is "ov7670_config";
end ov7670_top_ov7670_config_0_0_ov7670_config;

architecture STRUCTURE of ov7670_top_ov7670_config_0_0_ov7670_config is
  signal my_master_n_10 : STD_LOGIC;
  signal my_master_n_11 : STD_LOGIC;
  signal my_master_n_12 : STD_LOGIC;
  signal my_master_n_13 : STD_LOGIC;
  signal my_master_n_14 : STD_LOGIC;
  signal my_master_n_15 : STD_LOGIC;
  signal my_master_n_16 : STD_LOGIC;
  signal my_master_n_17 : STD_LOGIC;
  signal my_master_n_18 : STD_LOGIC;
  signal my_master_n_19 : STD_LOGIC;
  signal my_master_n_20 : STD_LOGIC;
  signal my_master_n_21 : STD_LOGIC;
  signal my_master_n_22 : STD_LOGIC;
  signal my_master_n_23 : STD_LOGIC;
  signal my_master_n_24 : STD_LOGIC;
  signal my_master_n_25 : STD_LOGIC;
  signal my_master_n_26 : STD_LOGIC;
  signal my_master_n_27 : STD_LOGIC;
  signal my_master_n_28 : STD_LOGIC;
  signal my_master_n_29 : STD_LOGIC;
  signal my_master_n_30 : STD_LOGIC;
  signal my_master_n_31 : STD_LOGIC;
  signal my_master_n_32 : STD_LOGIC;
  signal my_master_n_33 : STD_LOGIC;
  signal my_master_n_4 : STD_LOGIC;
  signal my_master_n_5 : STD_LOGIC;
  signal my_master_n_6 : STD_LOGIC;
  signal my_master_n_7 : STD_LOGIC;
  signal my_master_n_8 : STD_LOGIC;
  signal my_master_n_9 : STD_LOGIC;
  signal my_rom_n_0 : STD_LOGIC;
  signal my_rom_n_1 : STD_LOGIC;
  signal my_rom_n_10 : STD_LOGIC;
  signal my_rom_n_11 : STD_LOGIC;
  signal my_rom_n_12 : STD_LOGIC;
  signal my_rom_n_13 : STD_LOGIC;
  signal my_rom_n_2 : STD_LOGIC;
  signal my_rom_n_3 : STD_LOGIC;
  signal my_rom_n_4 : STD_LOGIC;
  signal my_rom_n_5 : STD_LOGIC;
  signal my_rom_n_6 : STD_LOGIC;
  signal my_rom_n_7 : STD_LOGIC;
  signal my_rom_n_8 : STD_LOGIC;
  signal my_rom_n_9 : STD_LOGIC;
  signal rom_addr : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal sccb_ready : STD_LOGIC;
  signal sccb_start : STD_LOGIC;
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 to 1 );
begin
my_master: entity work.ov7670_top_ov7670_config_0_0_ov7670_config_master
     port map (
      D(0) => my_master_n_4,
      \FSM_sequential_state_reg[1]\(0) => my_master_n_5,
      clk => clk,
      config_done => config_done,
      reset => reset,
      \rom_addr_reg[0]_0\ => my_master_n_6,
      \rom_addr_reg[0]_1\ => my_master_n_7,
      \rom_addr_reg[0]_10\ => my_master_n_16,
      \rom_addr_reg[0]_11\ => my_master_n_17,
      \rom_addr_reg[0]_12\ => my_master_n_18,
      \rom_addr_reg[0]_13\ => my_master_n_19,
      \rom_addr_reg[0]_14\ => my_master_n_20,
      \rom_addr_reg[0]_15\ => my_master_n_21,
      \rom_addr_reg[0]_16\ => my_master_n_22,
      \rom_addr_reg[0]_17\ => my_master_n_23,
      \rom_addr_reg[0]_18\ => my_master_n_24,
      \rom_addr_reg[0]_19\ => my_master_n_25,
      \rom_addr_reg[0]_2\ => my_master_n_8,
      \rom_addr_reg[0]_20\ => my_master_n_26,
      \rom_addr_reg[0]_21\ => my_master_n_27,
      \rom_addr_reg[0]_22\ => my_master_n_28,
      \rom_addr_reg[0]_23\ => my_master_n_29,
      \rom_addr_reg[0]_24\ => my_master_n_30,
      \rom_addr_reg[0]_25\ => my_master_n_31,
      \rom_addr_reg[0]_26\ => my_master_n_32,
      \rom_addr_reg[0]_3\ => my_master_n_9,
      \rom_addr_reg[0]_4\ => my_master_n_10,
      \rom_addr_reg[0]_5\ => my_master_n_11,
      \rom_addr_reg[0]_6\ => my_master_n_12,
      \rom_addr_reg[0]_7\ => my_master_n_13,
      \rom_addr_reg[0]_8\ => my_master_n_14,
      \rom_addr_reg[0]_9\ => my_master_n_15,
      \rom_addr_reg[1]_0\ => my_master_n_33,
      \rom_addr_reg[7]_0\(1 downto 0) => rom_addr(7 downto 6),
      sccb_ready => sccb_ready,
      sccb_start => sccb_start,
      \state__0\(0) => \state__0\(1)
    );
my_rom: entity work.ov7670_top_ov7670_config_0_0_ov7670_rom
     port map (
      \addr_shift_reg[1]\ => my_master_n_13,
      \addr_shift_reg[1]_0\ => my_master_n_26,
      \addr_shift_reg[2]\ => my_master_n_14,
      \addr_shift_reg[2]_0\ => my_master_n_27,
      \addr_shift_reg[3]\ => my_master_n_15,
      \addr_shift_reg[3]_0\ => my_master_n_28,
      \addr_shift_reg[4]\ => my_master_n_16,
      \addr_shift_reg[4]_0\ => my_master_n_29,
      \addr_shift_reg[5]\ => my_master_n_17,
      \addr_shift_reg[5]_0\ => my_master_n_30,
      \addr_shift_reg[6]\ => my_master_n_18,
      \addr_shift_reg[6]_0\ => my_master_n_31,
      \addr_shift_reg[7]\ => my_master_n_19,
      \addr_shift_reg[7]_0\ => my_master_n_32,
      \data_shift_reg[1]\(0) => rom_addr(6),
      \data_shift_reg[1]_0\ => my_master_n_6,
      \data_shift_reg[1]_1\ => my_master_n_20,
      \data_shift_reg[2]\ => my_master_n_7,
      \data_shift_reg[2]_0\ => my_master_n_33,
      \data_shift_reg[3]\ => my_master_n_8,
      \data_shift_reg[3]_0\ => my_master_n_21,
      \data_shift_reg[4]\ => my_master_n_9,
      \data_shift_reg[4]_0\ => my_master_n_22,
      \data_shift_reg[5]\ => my_master_n_10,
      \data_shift_reg[5]_0\ => my_master_n_23,
      \data_shift_reg[6]\ => my_master_n_11,
      \data_shift_reg[6]_0\ => my_master_n_24,
      \data_shift_reg[7]\ => my_master_n_12,
      \data_shift_reg[7]_0\ => my_master_n_25,
      \rom_addr_reg[6]\ => my_rom_n_0,
      \rom_addr_reg[6]_0\ => my_rom_n_1,
      \rom_addr_reg[6]_1\ => my_rom_n_2,
      \rom_addr_reg[6]_10\ => my_rom_n_11,
      \rom_addr_reg[6]_11\ => my_rom_n_12,
      \rom_addr_reg[6]_12\ => my_rom_n_13,
      \rom_addr_reg[6]_2\ => my_rom_n_3,
      \rom_addr_reg[6]_3\ => my_rom_n_4,
      \rom_addr_reg[6]_4\ => my_rom_n_5,
      \rom_addr_reg[6]_5\ => my_rom_n_6,
      \rom_addr_reg[6]_6\ => my_rom_n_7,
      \rom_addr_reg[6]_7\ => my_rom_n_8,
      \rom_addr_reg[6]_8\ => my_rom_n_9,
      \rom_addr_reg[6]_9\ => my_rom_n_10
    );
my_sccb: entity work.ov7670_top_ov7670_config_0_0_sccb_controller
     port map (
      D(0) => my_master_n_5,
      \FSM_sequential_state_reg[1]_0\(0) => \state__0\(1),
      \addr_shift_reg[1]_0\ => my_rom_n_7,
      \addr_shift_reg[2]_0\ => my_rom_n_8,
      \addr_shift_reg[3]_0\ => my_rom_n_9,
      \addr_shift_reg[4]_0\ => my_rom_n_10,
      \addr_shift_reg[5]_0\ => my_rom_n_11,
      \addr_shift_reg[6]_0\ => my_rom_n_12,
      \addr_shift_reg[7]_0\ => my_rom_n_13,
      clk => clk,
      \data_shift_reg[0]_0\(0) => my_master_n_4,
      \data_shift_reg[1]_0\(0) => rom_addr(7),
      \data_shift_reg[1]_1\ => my_rom_n_0,
      \data_shift_reg[2]_0\ => my_rom_n_1,
      \data_shift_reg[3]_0\ => my_rom_n_2,
      \data_shift_reg[4]_0\ => my_rom_n_3,
      \data_shift_reg[5]_0\ => my_rom_n_4,
      \data_shift_reg[6]_0\ => my_rom_n_5,
      \data_shift_reg[7]_0\ => my_rom_n_6,
      reset => reset,
      sccb_ready => sccb_ready,
      sccb_start => sccb_start,
      sioc => sioc,
      siod => siod
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ov7670_top_ov7670_config_0_0 is
  port (
    clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    sioc : out STD_LOGIC;
    siod : inout STD_LOGIC;
    config_done : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of ov7670_top_ov7670_config_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of ov7670_top_ov7670_config_0_0 : entity is "ov7670_top_ov7670_config_0_0,ov7670_config,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of ov7670_top_ov7670_config_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of ov7670_top_ov7670_config_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of ov7670_top_ov7670_config_0_0 : entity is "ov7670_config,Vivado 2025.2";
end ov7670_top_ov7670_config_0_0;

architecture STRUCTURE of ov7670_top_ov7670_config_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of reset : signal is "xilinx.com:signal:reset:1.0 reset RST";
  attribute X_INTERFACE_MODE of reset : signal is "slave";
  attribute X_INTERFACE_PARAMETER of reset : signal is "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
begin
inst: entity work.ov7670_top_ov7670_config_0_0_ov7670_config
     port map (
      clk => clk,
      config_done => config_done,
      reset => reset,
      sioc => sioc,
      siod => siod
    );
end STRUCTURE;
