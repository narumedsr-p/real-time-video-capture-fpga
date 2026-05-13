-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Tue May 12 13:27:47 2026
-- Host        : LAPTOP-L8V7HB55 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               d:/Chula/hwsyn/Project_fin/Real-Time-Video-Capture-FPGA/real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ip/ov7670_top_ov7670_capture_0_0/ov7670_top_ov7670_capture_0_0_sim_netlist.vhdl
-- Design      : ov7670_top_ov7670_capture_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ov7670_top_ov7670_capture_0_0_ov7670_capture is
  port (
    dout : out STD_LOGIC_VECTOR ( 11 downto 0 );
    \addr__1_0\ : out STD_LOGIC;
    addr : out STD_LOGIC_VECTOR ( 15 downto 0 );
    we : out STD_LOGIC;
    vsync : in STD_LOGIC;
    clk : in STD_LOGIC;
    href : in STD_LOGIC;
    pclk : in STD_LOGIC;
    d : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of ov7670_top_ov7670_capture_0_0_ov7670_capture : entity is "ov7670_capture";
end ov7670_top_ov7670_capture_0_0_ov7670_capture;

architecture STRUCTURE of ov7670_top_ov7670_capture_0_0_ov7670_capture is
  signal A : STD_LOGIC_VECTOR ( 8 downto 0 );
  signal C : STD_LOGIC_VECTOR ( 8 downto 0 );
  signal \^addr\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal addr0 : STD_LOGIC_VECTOR ( 16 downto 7 );
  signal \addr[10]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \addr[10]_INST_0_i_1_n_1\ : STD_LOGIC;
  signal \addr[10]_INST_0_i_1_n_2\ : STD_LOGIC;
  signal \addr[10]_INST_0_i_1_n_3\ : STD_LOGIC;
  signal \addr[10]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \addr[10]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \addr[10]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \addr[10]_INST_0_n_0\ : STD_LOGIC;
  signal \addr[10]_INST_0_n_1\ : STD_LOGIC;
  signal \addr[10]_INST_0_n_2\ : STD_LOGIC;
  signal \addr[10]_INST_0_n_3\ : STD_LOGIC;
  signal \addr[14]_INST_0_i_1_n_3\ : STD_LOGIC;
  signal \addr[14]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \addr[14]_INST_0_i_2_n_1\ : STD_LOGIC;
  signal \addr[14]_INST_0_i_2_n_2\ : STD_LOGIC;
  signal \addr[14]_INST_0_i_2_n_3\ : STD_LOGIC;
  signal \addr[14]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \addr[14]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \addr[14]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \addr[14]_INST_0_i_6_n_0\ : STD_LOGIC;
  signal \addr[14]_INST_0_n_2\ : STD_LOGIC;
  signal \addr[14]_INST_0_n_3\ : STD_LOGIC;
  signal \addr[6]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \addr[6]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \addr[6]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \addr[6]_INST_0_n_0\ : STD_LOGIC;
  signal \addr[6]_INST_0_n_1\ : STD_LOGIC;
  signal \addr[6]_INST_0_n_2\ : STD_LOGIC;
  signal \addr[6]_INST_0_n_3\ : STD_LOGIC;
  signal \addr__0_n_0\ : STD_LOGIC;
  signal \addr__12_n_0\ : STD_LOGIC;
  signal \addr__13_n_0\ : STD_LOGIC;
  signal \addr__14_n_0\ : STD_LOGIC;
  signal \addr__15_n_0\ : STD_LOGIC;
  signal \addr__16_n_0\ : STD_LOGIC;
  signal \^addr__1_0\ : STD_LOGIC;
  signal \addr__1_i_1_n_0\ : STD_LOGIC;
  signal \addr__1_i_4_n_0\ : STD_LOGIC;
  signal \addr__2_i_2_n_0\ : STD_LOGIC;
  signal \addr__3_i_2_n_0\ : STD_LOGIC;
  signal \addr__7_n_0\ : STD_LOGIC;
  signal byte_phase_i_1_n_0 : STD_LOGIC;
  signal byte_phase_reg_n_0 : STD_LOGIC;
  signal d_latch : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal d_latch_0 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal d_r1 : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal d_r2 : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \dout[11]_i_1_n_0\ : STD_LOGIC;
  signal \dout[11]_i_2_n_0\ : STD_LOGIC;
  signal \dout[11]_i_3_n_0\ : STD_LOGIC;
  signal href_r1 : STD_LOGIC;
  signal href_r2 : STD_LOGIC;
  signal old_href : STD_LOGIC;
  signal old_href_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 0 to 0 );
  signal pclk_r1 : STD_LOGIC;
  signal pclk_r2 : STD_LOGIC;
  signal vsync_r1 : STD_LOGIC;
  signal vsync_r2 : STD_LOGIC;
  signal x_cnt : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \x_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \x_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal y_cnt : STD_LOGIC;
  signal \y_cnt[6]_i_2_n_0\ : STD_LOGIC;
  signal y_cnt_reg : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \NLW_addr[14]_INST_0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_addr[14]_INST_0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_addr[14]_INST_0_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_addr[14]_INST_0_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \addr[10]_INST_0\ : label is 35;
  attribute ADDER_THRESHOLD of \addr[14]_INST_0\ : label is 35;
  attribute ADDER_THRESHOLD of \addr[6]_INST_0\ : label is 35;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \addr__0_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \addr__12_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \addr__13_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \addr__14_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \addr__15_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \addr__16_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \addr__1_i_3\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \addr__2_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \addr__3_i_2\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \addr__4_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \addr__5_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \addr__6_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of byte_phase_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \dout[11]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of old_href_i_1 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \x_cnt[0]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \y_cnt[6]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \y_cnt[7]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \y_cnt[8]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \y_cnt[9]_i_1\ : label is "soft_lutpair2";
begin
  addr(15 downto 0) <= \^addr\(15 downto 0);
  \addr__1_0\ <= \^addr__1_0\;
\addr[10]_INST_0\: unisim.vcomponents.CARRY4
     port map (
      CI => \addr[6]_INST_0_n_0\,
      CO(3) => \addr[10]_INST_0_n_0\,
      CO(2) => \addr[10]_INST_0_n_1\,
      CO(1) => \addr[10]_INST_0_n_2\,
      CO(0) => \addr[10]_INST_0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \^addr\(12 downto 9),
      S(3 downto 0) => addr0(13 downto 10)
    );
\addr[10]_INST_0_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \addr[10]_INST_0_i_1_n_0\,
      CO(2) => \addr[10]_INST_0_i_1_n_1\,
      CO(1) => \addr[10]_INST_0_i_1_n_2\,
      CO(0) => \addr[10]_INST_0_i_1_n_3\,
      CYINIT => '0',
      DI(3) => y_cnt_reg(5),
      DI(2) => \addr__12_n_0\,
      DI(1) => \addr__13_n_0\,
      DI(0) => '0',
      O(3 downto 0) => addr0(10 downto 7),
      S(3) => \addr[10]_INST_0_i_2_n_0\,
      S(2) => \addr[10]_INST_0_i_3_n_0\,
      S(1) => \addr[10]_INST_0_i_4_n_0\,
      S(0) => \addr__14_n_0\
    );
\addr[10]_INST_0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => y_cnt_reg(5),
      I1 => \addr__13_n_0\,
      O => \addr[10]_INST_0_i_2_n_0\
    );
\addr[10]_INST_0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \addr__12_n_0\,
      I1 => \addr__14_n_0\,
      O => \addr[10]_INST_0_i_3_n_0\
    );
\addr[10]_INST_0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \addr__13_n_0\,
      I1 => \addr__15_n_0\,
      O => \addr[10]_INST_0_i_4_n_0\
    );
\addr[14]_INST_0\: unisim.vcomponents.CARRY4
     port map (
      CI => \addr[10]_INST_0_n_0\,
      CO(3 downto 2) => \NLW_addr[14]_INST_0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \addr[14]_INST_0_n_2\,
      CO(0) => \addr[14]_INST_0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_addr[14]_INST_0_O_UNCONNECTED\(3),
      O(2 downto 0) => \^addr\(15 downto 13),
      S(3) => '0',
      S(2 downto 0) => addr0(16 downto 14)
    );
\addr[14]_INST_0_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \addr[14]_INST_0_i_2_n_0\,
      CO(3 downto 1) => \NLW_addr[14]_INST_0_i_1_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \addr[14]_INST_0_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 2) => \NLW_addr[14]_INST_0_i_1_O_UNCONNECTED\(3 downto 2),
      O(1 downto 0) => addr0(16 downto 15),
      S(3 downto 2) => B"00",
      S(1 downto 0) => y_cnt_reg(9 downto 8)
    );
\addr[14]_INST_0_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \addr[10]_INST_0_i_1_n_0\,
      CO(3) => \addr[14]_INST_0_i_2_n_0\,
      CO(2) => \addr[14]_INST_0_i_2_n_1\,
      CO(1) => \addr[14]_INST_0_i_2_n_2\,
      CO(0) => \addr[14]_INST_0_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => y_cnt_reg(9 downto 6),
      O(3 downto 0) => addr0(14 downto 11),
      S(3) => \addr[14]_INST_0_i_3_n_0\,
      S(2) => \addr[14]_INST_0_i_4_n_0\,
      S(1) => \addr[14]_INST_0_i_5_n_0\,
      S(0) => \addr[14]_INST_0_i_6_n_0\
    );
\addr[14]_INST_0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => y_cnt_reg(9),
      I1 => y_cnt_reg(7),
      O => \addr[14]_INST_0_i_3_n_0\
    );
\addr[14]_INST_0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => y_cnt_reg(8),
      I1 => y_cnt_reg(6),
      O => \addr[14]_INST_0_i_4_n_0\
    );
\addr[14]_INST_0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => y_cnt_reg(7),
      I1 => y_cnt_reg(5),
      O => \addr[14]_INST_0_i_5_n_0\
    );
\addr[14]_INST_0_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => y_cnt_reg(6),
      I1 => \addr__12_n_0\,
      O => \addr[14]_INST_0_i_6_n_0\
    );
\addr[6]_INST_0\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \addr[6]_INST_0_n_0\,
      CO(2) => \addr[6]_INST_0_n_1\,
      CO(1) => \addr[6]_INST_0_n_2\,
      CO(0) => \addr[6]_INST_0_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 1) => addr0(8 downto 7),
      DI(0) => \addr__15_n_0\,
      O(3 downto 0) => \^addr\(8 downto 5),
      S(3) => addr0(9),
      S(2) => \addr[6]_INST_0_i_1_n_0\,
      S(1) => \addr[6]_INST_0_i_2_n_0\,
      S(0) => \addr[6]_INST_0_i_3_n_0\
    );
\addr[6]_INST_0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => addr0(8),
      I1 => \addr__7_n_0\,
      O => \addr[6]_INST_0_i_1_n_0\
    );
\addr[6]_INST_0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => addr0(7),
      I1 => \addr__16_n_0\,
      O => \addr[6]_INST_0_i_2_n_0\
    );
\addr[6]_INST_0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \addr__15_n_0\,
      I1 => \addr__0_n_0\,
      O => \addr[6]_INST_0_i_3_n_0\
    );
\addr__0\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => x_cnt(0),
      D => C(6),
      Q => \addr__0_n_0\,
      R => \addr__1_i_1_n_0\
    );
\addr__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D020"
    )
        port map (
      I0 => \^addr__1_0\,
      I1 => \addr__1_i_4_n_0\,
      I2 => byte_phase_reg_n_0,
      I3 => \addr__0_n_0\,
      O => C(6)
    );
\addr__1\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => x_cnt(0),
      D => C(5),
      Q => \^addr__1_0\,
      R => \addr__1_i_1_n_0\
    );
\addr__12\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => y_cnt,
      D => A(3),
      Q => \addr__12_n_0\,
      R => \addr__1_i_1_n_0\
    );
\addr__12_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \addr__14_n_0\,
      I1 => y_cnt_reg(0),
      I2 => \addr__15_n_0\,
      I3 => \addr__13_n_0\,
      I4 => \addr__12_n_0\,
      O => A(3)
    );
\addr__13\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => y_cnt,
      D => A(2),
      Q => \addr__13_n_0\,
      R => \addr__1_i_1_n_0\
    );
\addr__13_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \addr__15_n_0\,
      I1 => y_cnt_reg(0),
      I2 => \addr__14_n_0\,
      I3 => \addr__13_n_0\,
      O => A(2)
    );
\addr__14\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => y_cnt,
      D => A(1),
      Q => \addr__14_n_0\,
      R => \addr__1_i_1_n_0\
    );
\addr__14_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => y_cnt_reg(0),
      I1 => \addr__15_n_0\,
      I2 => \addr__14_n_0\,
      O => A(1)
    );
\addr__15\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => y_cnt,
      D => A(0),
      Q => \addr__15_n_0\,
      R => \addr__1_i_1_n_0\
    );
\addr__15_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => y_cnt_reg(0),
      I1 => \addr__15_n_0\,
      O => A(0)
    );
\addr__16\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => x_cnt(0),
      D => C(7),
      Q => \addr__16_n_0\,
      R => \addr__1_i_1_n_0\
    );
\addr__16_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"DF002000"
    )
        port map (
      I0 => \addr__0_n_0\,
      I1 => \addr__1_i_4_n_0\,
      I2 => \^addr__1_0\,
      I3 => byte_phase_reg_n_0,
      I4 => \addr__16_n_0\,
      O => C(7)
    );
\addr__1_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => pclk_r1,
      I1 => pclk_r2,
      I2 => vsync_r2,
      O => \addr__1_i_1_n_0\
    );
\addr__1_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08000C00"
    )
        port map (
      I0 => byte_phase_reg_n_0,
      I1 => pclk_r1,
      I2 => pclk_r2,
      I3 => href_r2,
      I4 => old_href,
      O => x_cnt(0)
    );
\addr__1_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"84"
    )
        port map (
      I0 => \addr__1_i_4_n_0\,
      I1 => byte_phase_reg_n_0,
      I2 => \^addr__1_0\,
      O => C(5)
    );
\addr__1_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \^addr\(4),
      I1 => \^addr\(2),
      I2 => \^addr\(0),
      I3 => \x_cnt_reg_n_0_[0]\,
      I4 => \^addr\(1),
      I5 => \^addr\(3),
      O => \addr__1_i_4_n_0\
    );
\addr__2\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => x_cnt(0),
      D => C(4),
      Q => \^addr\(4),
      R => \addr__1_i_1_n_0\
    );
\addr__2_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \addr__2_i_2_n_0\,
      I1 => byte_phase_reg_n_0,
      I2 => \^addr\(4),
      O => C(4)
    );
\addr__2_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \^addr\(3),
      I1 => \^addr\(1),
      I2 => \x_cnt_reg_n_0_[0]\,
      I3 => \^addr\(0),
      I4 => \^addr\(2),
      O => \addr__2_i_2_n_0\
    );
\addr__3\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => x_cnt(0),
      D => C(3),
      Q => \^addr\(3),
      R => \addr__1_i_1_n_0\
    );
\addr__3_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFF000080000000"
    )
        port map (
      I0 => \^addr\(2),
      I1 => \^addr\(0),
      I2 => \x_cnt_reg_n_0_[0]\,
      I3 => \^addr\(1),
      I4 => \addr__3_i_2_n_0\,
      I5 => \^addr\(3),
      O => C(3)
    );
\addr__3_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => byte_phase_reg_n_0,
      I1 => href_r2,
      O => \addr__3_i_2_n_0\
    );
\addr__4\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => x_cnt(0),
      D => C(2),
      Q => \^addr\(2),
      R => \addr__1_i_1_n_0\
    );
\addr__4_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7F008000"
    )
        port map (
      I0 => \^addr\(1),
      I1 => \x_cnt_reg_n_0_[0]\,
      I2 => \^addr\(0),
      I3 => byte_phase_reg_n_0,
      I4 => \^addr\(2),
      O => C(2)
    );
\addr__5\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => x_cnt(0),
      D => C(1),
      Q => \^addr\(1),
      R => \addr__1_i_1_n_0\
    );
\addr__5_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7080"
    )
        port map (
      I0 => \^addr\(0),
      I1 => \x_cnt_reg_n_0_[0]\,
      I2 => byte_phase_reg_n_0,
      I3 => \^addr\(1),
      O => C(1)
    );
\addr__6\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => x_cnt(0),
      D => C(0),
      Q => \^addr\(0),
      R => \addr__1_i_1_n_0\
    );
\addr__6_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => byte_phase_reg_n_0,
      I1 => \x_cnt_reg_n_0_[0]\,
      I2 => \^addr\(0),
      O => C(0)
    );
\addr__7\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => x_cnt(0),
      D => C(8),
      Q => \addr__7_n_0\,
      R => \addr__1_i_1_n_0\
    );
addr_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"DFFF000020000000"
    )
        port map (
      I0 => \^addr__1_0\,
      I1 => \addr__1_i_4_n_0\,
      I2 => \addr__0_n_0\,
      I3 => \addr__16_n_0\,
      I4 => \addr__3_i_2_n_0\,
      I5 => \addr__7_n_0\,
      O => C(8)
    );
byte_phase_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"C1CCC4CC"
    )
        port map (
      I0 => vsync_r2,
      I1 => byte_phase_reg_n_0,
      I2 => pclk_r2,
      I3 => pclk_r1,
      I4 => href_r2,
      O => byte_phase_i_1_n_0
    );
byte_phase_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => byte_phase_i_1_n_0,
      Q => byte_phase_reg_n_0,
      R => '0'
    );
\d_latch[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00040000"
    )
        port map (
      I0 => byte_phase_reg_n_0,
      I1 => href_r2,
      I2 => vsync_r2,
      I3 => pclk_r2,
      I4 => pclk_r1,
      O => d_latch_0(0)
    );
\d_latch_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => d_latch_0(0),
      D => d_r2(0),
      Q => d_latch(0),
      R => '0'
    );
\d_latch_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => d_latch_0(0),
      D => d_r2(1),
      Q => d_latch(1),
      R => '0'
    );
\d_latch_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => d_latch_0(0),
      D => d_r2(2),
      Q => d_latch(2),
      R => '0'
    );
\d_latch_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => d_latch_0(0),
      D => d_r2(4),
      Q => d_latch(4),
      R => '0'
    );
\d_latch_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => d_latch_0(0),
      D => d_r2(5),
      Q => d_latch(5),
      R => '0'
    );
\d_latch_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => d_latch_0(0),
      D => d_r2(6),
      Q => d_latch(6),
      R => '0'
    );
\d_latch_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => d_latch_0(0),
      D => d_r2(7),
      Q => d_latch(7),
      R => '0'
    );
\d_r1_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => d(0),
      Q => d_r1(0),
      R => '0'
    );
\d_r1_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => d(1),
      Q => d_r1(1),
      R => '0'
    );
\d_r1_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => d(2),
      Q => d_r1(2),
      R => '0'
    );
\d_r1_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => d(3),
      Q => d_r1(3),
      R => '0'
    );
\d_r1_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => d(4),
      Q => d_r1(4),
      R => '0'
    );
\d_r1_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => d(5),
      Q => d_r1(5),
      R => '0'
    );
\d_r1_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => d(6),
      Q => d_r1(6),
      R => '0'
    );
\d_r1_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => d(7),
      Q => d_r1(7),
      R => '0'
    );
\d_r2_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => d_r1(0),
      Q => d_r2(0),
      R => '0'
    );
\d_r2_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => d_r1(1),
      Q => d_r2(1),
      R => '0'
    );
\d_r2_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => d_r1(2),
      Q => d_r2(2),
      R => '0'
    );
\d_r2_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => d_r1(3),
      Q => d_r2(3),
      R => '0'
    );
\d_r2_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => d_r1(4),
      Q => d_r2(4),
      R => '0'
    );
\d_r2_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => d_r1(5),
      Q => d_r2(5),
      R => '0'
    );
\d_r2_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => d_r1(6),
      Q => d_r2(6),
      R => '0'
    );
\d_r2_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => d_r1(7),
      Q => d_r2(7),
      R => '0'
    );
\dout[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000002020222"
    )
        port map (
      I0 => \dout[11]_i_2_n_0\,
      I1 => \dout[11]_i_3_n_0\,
      I2 => \addr__7_n_0\,
      I3 => \addr__16_n_0\,
      I4 => \addr__0_n_0\,
      I5 => y_cnt_reg(0),
      O => \dout[11]_i_1_n_0\
    );
\dout[11]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000000"
    )
        port map (
      I0 => vsync_r2,
      I1 => pclk_r1,
      I2 => pclk_r2,
      I3 => href_r2,
      I4 => byte_phase_reg_n_0,
      O => \dout[11]_i_2_n_0\
    );
\dout[11]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEEEEEEEEEEEEEEE"
    )
        port map (
      I0 => y_cnt_reg(9),
      I1 => \x_cnt_reg_n_0_[0]\,
      I2 => y_cnt_reg(7),
      I3 => y_cnt_reg(8),
      I4 => y_cnt_reg(5),
      I5 => y_cnt_reg(6),
      O => \dout[11]_i_3_n_0\
    );
\dout_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dout[11]_i_1_n_0\,
      D => d_r2(1),
      Q => dout(0),
      R => '0'
    );
\dout_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dout[11]_i_1_n_0\,
      D => d_latch(6),
      Q => dout(10),
      R => '0'
    );
\dout_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dout[11]_i_1_n_0\,
      D => d_latch(7),
      Q => dout(11),
      R => '0'
    );
\dout_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dout[11]_i_1_n_0\,
      D => d_r2(2),
      Q => dout(1),
      R => '0'
    );
\dout_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dout[11]_i_1_n_0\,
      D => d_r2(3),
      Q => dout(2),
      R => '0'
    );
\dout_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dout[11]_i_1_n_0\,
      D => d_r2(4),
      Q => dout(3),
      R => '0'
    );
\dout_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dout[11]_i_1_n_0\,
      D => d_r2(7),
      Q => dout(4),
      R => '0'
    );
\dout_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dout[11]_i_1_n_0\,
      D => d_latch(0),
      Q => dout(5),
      R => '0'
    );
\dout_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dout[11]_i_1_n_0\,
      D => d_latch(1),
      Q => dout(6),
      R => '0'
    );
\dout_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dout[11]_i_1_n_0\,
      D => d_latch(2),
      Q => dout(7),
      R => '0'
    );
\dout_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dout[11]_i_1_n_0\,
      D => d_latch(4),
      Q => dout(8),
      R => '0'
    );
\dout_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \dout[11]_i_1_n_0\,
      D => d_latch(5),
      Q => dout(9),
      R => '0'
    );
href_r1_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => href,
      Q => href_r1,
      R => '0'
    );
href_r2_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => href_r1,
      Q => href_r2,
      R => '0'
    );
old_href_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => href_r2,
      I1 => pclk_r1,
      I2 => pclk_r2,
      I3 => old_href,
      O => old_href_i_1_n_0
    );
old_href_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => old_href_i_1_n_0,
      Q => old_href,
      R => '0'
    );
pclk_r1_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => pclk,
      Q => pclk_r1,
      R => '0'
    );
pclk_r2_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => pclk_r1,
      Q => pclk_r2,
      R => '0'
    );
vsync_r1_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => vsync,
      Q => vsync_r1,
      R => '0'
    );
vsync_r2_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => vsync_r1,
      Q => vsync_r2,
      R => '0'
    );
we_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \dout[11]_i_1_n_0\,
      Q => we,
      R => '0'
    );
\x_cnt[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => byte_phase_reg_n_0,
      I1 => \x_cnt_reg_n_0_[0]\,
      O => \x_cnt[0]_i_1_n_0\
    );
\x_cnt_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => x_cnt(0),
      D => \x_cnt[0]_i_1_n_0\,
      Q => \x_cnt_reg_n_0_[0]\,
      R => \addr__1_i_1_n_0\
    );
\y_cnt[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => href_r2,
      I1 => old_href,
      I2 => pclk_r2,
      I3 => pclk_r1,
      O => y_cnt
    );
\y_cnt[0]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => y_cnt_reg(0),
      O => p_0_in(0)
    );
\y_cnt[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => \addr__13_n_0\,
      I1 => \addr__15_n_0\,
      I2 => y_cnt_reg(0),
      I3 => \addr__14_n_0\,
      I4 => \addr__12_n_0\,
      I5 => y_cnt_reg(5),
      O => A(4)
    );
\y_cnt[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \y_cnt[6]_i_2_n_0\,
      I1 => y_cnt_reg(6),
      O => A(5)
    );
\y_cnt[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => y_cnt_reg(5),
      I1 => \addr__13_n_0\,
      I2 => \addr__15_n_0\,
      I3 => y_cnt_reg(0),
      I4 => \addr__14_n_0\,
      I5 => \addr__12_n_0\,
      O => \y_cnt[6]_i_2_n_0\
    );
\y_cnt[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B4"
    )
        port map (
      I0 => \y_cnt[6]_i_2_n_0\,
      I1 => y_cnt_reg(6),
      I2 => y_cnt_reg(7),
      O => A(6)
    );
\y_cnt[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DF20"
    )
        port map (
      I0 => y_cnt_reg(6),
      I1 => \y_cnt[6]_i_2_n_0\,
      I2 => y_cnt_reg(7),
      I3 => y_cnt_reg(8),
      O => A(7)
    );
\y_cnt[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F7FF0800"
    )
        port map (
      I0 => y_cnt_reg(8),
      I1 => y_cnt_reg(7),
      I2 => \y_cnt[6]_i_2_n_0\,
      I3 => y_cnt_reg(6),
      I4 => y_cnt_reg(9),
      O => A(8)
    );
\y_cnt_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => y_cnt,
      D => p_0_in(0),
      Q => y_cnt_reg(0),
      R => \addr__1_i_1_n_0\
    );
\y_cnt_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => y_cnt,
      D => A(4),
      Q => y_cnt_reg(5),
      R => \addr__1_i_1_n_0\
    );
\y_cnt_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => y_cnt,
      D => A(5),
      Q => y_cnt_reg(6),
      R => \addr__1_i_1_n_0\
    );
\y_cnt_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => y_cnt,
      D => A(6),
      Q => y_cnt_reg(7),
      R => \addr__1_i_1_n_0\
    );
\y_cnt_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => y_cnt,
      D => A(7),
      Q => y_cnt_reg(8),
      R => \addr__1_i_1_n_0\
    );
\y_cnt_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => y_cnt,
      D => A(8),
      Q => y_cnt_reg(9),
      R => \addr__1_i_1_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ov7670_top_ov7670_capture_0_0 is
  port (
    clk : in STD_LOGIC;
    pclk : in STD_LOGIC;
    vsync : in STD_LOGIC;
    href : in STD_LOGIC;
    d : in STD_LOGIC_VECTOR ( 7 downto 0 );
    addr : out STD_LOGIC_VECTOR ( 16 downto 0 );
    dout : out STD_LOGIC_VECTOR ( 11 downto 0 );
    we : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of ov7670_top_ov7670_capture_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of ov7670_top_ov7670_capture_0_0 : entity is "ov7670_top_ov7670_capture_0_0,ov7670_capture,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of ov7670_top_ov7670_capture_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of ov7670_top_ov7670_capture_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of ov7670_top_ov7670_capture_0_0 : entity is "ov7670_capture,Vivado 2025.2";
end ov7670_top_ov7670_capture_0_0;

architecture STRUCTURE of ov7670_top_ov7670_capture_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0";
begin
inst: entity work.ov7670_top_ov7670_capture_0_0_ov7670_capture
     port map (
      addr(15 downto 5) => addr(16 downto 6),
      addr(4 downto 0) => addr(4 downto 0),
      \addr__1_0\ => addr(5),
      clk => clk,
      d(7 downto 0) => d(7 downto 0),
      dout(11 downto 0) => dout(11 downto 0),
      href => href,
      pclk => pclk,
      vsync => vsync,
      we => we
    );
end STRUCTURE;
