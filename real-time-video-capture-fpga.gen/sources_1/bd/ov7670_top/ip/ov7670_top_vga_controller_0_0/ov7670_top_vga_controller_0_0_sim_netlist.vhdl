-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Tue May 12 13:27:47 2026
-- Host        : LAPTOP-L8V7HB55 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               d:/Chula/hwsyn/Project_fin/Real-Time-Video-Capture-FPGA/real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ip/ov7670_top_vga_controller_0_0/ov7670_top_vga_controller_0_0_sim_netlist.vhdl
-- Design      : ov7670_top_vga_controller_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ov7670_top_vga_controller_0_0_vga_controller is
  port (
    hsync : out STD_LOGIC;
    vsync : out STD_LOGIC;
    vga_rgb : out STD_LOGIC_VECTOR ( 11 downto 0 );
    frame_addr : out STD_LOGIC_VECTOR ( 16 downto 0 );
    pix_clk : in STD_LOGIC;
    frame_pixel : in STD_LOGIC_VECTOR ( 11 downto 0 );
    reset : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of ov7670_top_vga_controller_0_0_vga_controller : entity is "vga_controller";
end ov7670_top_vga_controller_0_0_vga_controller;

architecture STRUCTURE of ov7670_top_vga_controller_0_0_vga_controller is
  signal \^frame_addr\ : STD_LOGIC_VECTOR ( 16 downto 0 );
  signal frame_addr0 : STD_LOGIC_VECTOR ( 16 downto 7 );
  signal \frame_addr[10]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \frame_addr[10]_INST_0_i_1_n_1\ : STD_LOGIC;
  signal \frame_addr[10]_INST_0_i_1_n_2\ : STD_LOGIC;
  signal \frame_addr[10]_INST_0_i_1_n_3\ : STD_LOGIC;
  signal \frame_addr[10]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \frame_addr[10]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \frame_addr[10]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \frame_addr[10]_INST_0_n_0\ : STD_LOGIC;
  signal \frame_addr[10]_INST_0_n_1\ : STD_LOGIC;
  signal \frame_addr[10]_INST_0_n_2\ : STD_LOGIC;
  signal \frame_addr[10]_INST_0_n_3\ : STD_LOGIC;
  signal \frame_addr[14]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \frame_addr[14]_INST_0_i_2_n_1\ : STD_LOGIC;
  signal \frame_addr[14]_INST_0_i_2_n_2\ : STD_LOGIC;
  signal \frame_addr[14]_INST_0_i_2_n_3\ : STD_LOGIC;
  signal \frame_addr[14]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \frame_addr[14]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \frame_addr[14]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \frame_addr[14]_INST_0_n_2\ : STD_LOGIC;
  signal \frame_addr[14]_INST_0_n_3\ : STD_LOGIC;
  signal \frame_addr[6]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \frame_addr[6]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \frame_addr[6]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \frame_addr[6]_INST_0_n_0\ : STD_LOGIC;
  signal \frame_addr[6]_INST_0_n_1\ : STD_LOGIC;
  signal \frame_addr[6]_INST_0_n_2\ : STD_LOGIC;
  signal \frame_addr[6]_INST_0_n_3\ : STD_LOGIC;
  signal \h_cnt[4]_i_2_n_0\ : STD_LOGIC;
  signal \h_cnt[6]_i_2_n_0\ : STD_LOGIC;
  signal \h_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal hsync_delay : STD_LOGIC_VECTOR ( 0 to 0 );
  signal logic_x : STD_LOGIC_VECTOR ( 8 downto 6 );
  signal p_0_in : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal p_1_out : STD_LOGIC_VECTOR ( 0 to 0 );
  signal sel : STD_LOGIC;
  signal \v_cnt[1]_i_2_n_0\ : STD_LOGIC;
  signal \v_cnt[1]_i_3_n_0\ : STD_LOGIC;
  signal \v_cnt[2]_i_2_n_0\ : STD_LOGIC;
  signal \v_cnt[3]_i_2_n_0\ : STD_LOGIC;
  signal \v_cnt[5]_i_2_n_0\ : STD_LOGIC;
  signal \v_cnt[7]_i_2_n_0\ : STD_LOGIC;
  signal \v_cnt[8]_i_2_n_0\ : STD_LOGIC;
  signal \v_cnt[9]_i_3_n_0\ : STD_LOGIC;
  signal \v_cnt[9]_i_4_n_0\ : STD_LOGIC;
  signal v_cnt_reg : STD_LOGIC_VECTOR ( 9 downto 1 );
  signal \v_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \video_on_delay[0]_i_1_n_0\ : STD_LOGIC;
  signal \video_on_delay_reg_n_0_[0]\ : STD_LOGIC;
  signal \video_on_delay_reg_n_0_[1]\ : STD_LOGIC;
  signal vsync_delay : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \vsync_delay[0]_i_1_n_0\ : STD_LOGIC;
  signal \vsync_delay[0]_i_2_n_0\ : STD_LOGIC;
  signal \NLW_frame_addr[14]_INST_0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_frame_addr[14]_INST_0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_frame_addr[14]_INST_0_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_frame_addr[14]_INST_0_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \frame_addr[10]_INST_0\ : label is 35;
  attribute ADDER_THRESHOLD of \frame_addr[14]_INST_0\ : label is 35;
  attribute ADDER_THRESHOLD of \frame_addr[6]_INST_0\ : label is 35;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \h_cnt[2]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \h_cnt[3]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \h_cnt[5]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \h_cnt[6]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \v_cnt[0]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \v_cnt[1]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \v_cnt[1]_i_3\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \v_cnt[6]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \v_cnt[7]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \v_cnt[8]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \vga_rgb[0]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \vga_rgb[10]_INST_0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \vga_rgb[11]_INST_0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \vga_rgb[1]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \vga_rgb[2]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \vga_rgb[3]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \vga_rgb[4]_INST_0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \vga_rgb[5]_INST_0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \vga_rgb[6]_INST_0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \vga_rgb[7]_INST_0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \vga_rgb[8]_INST_0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \vga_rgb[9]_INST_0\ : label is "soft_lutpair9";
begin
  frame_addr(16 downto 0) <= \^frame_addr\(16 downto 0);
\frame_addr[10]_INST_0\: unisim.vcomponents.CARRY4
     port map (
      CI => \frame_addr[6]_INST_0_n_0\,
      CO(3) => \frame_addr[10]_INST_0_n_0\,
      CO(2) => \frame_addr[10]_INST_0_n_1\,
      CO(1) => \frame_addr[10]_INST_0_n_2\,
      CO(0) => \frame_addr[10]_INST_0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \^frame_addr\(13 downto 10),
      S(3 downto 0) => frame_addr0(13 downto 10)
    );
\frame_addr[10]_INST_0_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \frame_addr[10]_INST_0_i_1_n_0\,
      CO(2) => \frame_addr[10]_INST_0_i_1_n_1\,
      CO(1) => \frame_addr[10]_INST_0_i_1_n_2\,
      CO(0) => \frame_addr[10]_INST_0_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => v_cnt_reg(5 downto 3),
      DI(0) => '0',
      O(3 downto 0) => frame_addr0(10 downto 7),
      S(3) => \frame_addr[10]_INST_0_i_2_n_0\,
      S(2) => \frame_addr[10]_INST_0_i_3_n_0\,
      S(1) => \frame_addr[10]_INST_0_i_4_n_0\,
      S(0) => v_cnt_reg(2)
    );
\frame_addr[10]_INST_0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => v_cnt_reg(5),
      I1 => v_cnt_reg(3),
      O => \frame_addr[10]_INST_0_i_2_n_0\
    );
\frame_addr[10]_INST_0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => v_cnt_reg(4),
      I1 => v_cnt_reg(2),
      O => \frame_addr[10]_INST_0_i_3_n_0\
    );
\frame_addr[10]_INST_0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => v_cnt_reg(3),
      I1 => v_cnt_reg(1),
      O => \frame_addr[10]_INST_0_i_4_n_0\
    );
\frame_addr[14]_INST_0\: unisim.vcomponents.CARRY4
     port map (
      CI => \frame_addr[10]_INST_0_n_0\,
      CO(3 downto 2) => \NLW_frame_addr[14]_INST_0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \frame_addr[14]_INST_0_n_2\,
      CO(0) => \frame_addr[14]_INST_0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_frame_addr[14]_INST_0_O_UNCONNECTED\(3),
      O(2 downto 0) => \^frame_addr\(16 downto 14),
      S(3) => '0',
      S(2 downto 0) => frame_addr0(16 downto 14)
    );
\frame_addr[14]_INST_0_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \frame_addr[14]_INST_0_i_2_n_0\,
      CO(3 downto 2) => \NLW_frame_addr[14]_INST_0_i_1_CO_UNCONNECTED\(3 downto 2),
      CO(1) => frame_addr0(16),
      CO(0) => \NLW_frame_addr[14]_INST_0_i_1_CO_UNCONNECTED\(0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_frame_addr[14]_INST_0_i_1_O_UNCONNECTED\(3 downto 1),
      O(0) => frame_addr0(15),
      S(3 downto 1) => B"001",
      S(0) => v_cnt_reg(8)
    );
\frame_addr[14]_INST_0_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \frame_addr[10]_INST_0_i_1_n_0\,
      CO(3) => \frame_addr[14]_INST_0_i_2_n_0\,
      CO(2) => \frame_addr[14]_INST_0_i_2_n_1\,
      CO(1) => \frame_addr[14]_INST_0_i_2_n_2\,
      CO(0) => \frame_addr[14]_INST_0_i_2_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => v_cnt_reg(8 downto 6),
      O(3 downto 0) => frame_addr0(14 downto 11),
      S(3) => v_cnt_reg(7),
      S(2) => \frame_addr[14]_INST_0_i_3_n_0\,
      S(1) => \frame_addr[14]_INST_0_i_4_n_0\,
      S(0) => \frame_addr[14]_INST_0_i_5_n_0\
    );
\frame_addr[14]_INST_0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => v_cnt_reg(8),
      I1 => v_cnt_reg(6),
      O => \frame_addr[14]_INST_0_i_3_n_0\
    );
\frame_addr[14]_INST_0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => v_cnt_reg(7),
      I1 => v_cnt_reg(5),
      O => \frame_addr[14]_INST_0_i_4_n_0\
    );
\frame_addr[14]_INST_0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => v_cnt_reg(6),
      I1 => v_cnt_reg(4),
      O => \frame_addr[14]_INST_0_i_5_n_0\
    );
\frame_addr[6]_INST_0\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \frame_addr[6]_INST_0_n_0\,
      CO(2) => \frame_addr[6]_INST_0_n_1\,
      CO(1) => \frame_addr[6]_INST_0_n_2\,
      CO(0) => \frame_addr[6]_INST_0_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 1) => frame_addr0(8 downto 7),
      DI(0) => v_cnt_reg(1),
      O(3 downto 0) => \^frame_addr\(9 downto 6),
      S(3) => frame_addr0(9),
      S(2) => \frame_addr[6]_INST_0_i_1_n_0\,
      S(1) => \frame_addr[6]_INST_0_i_2_n_0\,
      S(0) => \frame_addr[6]_INST_0_i_3_n_0\
    );
\frame_addr[6]_INST_0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => frame_addr0(8),
      I1 => logic_x(8),
      O => \frame_addr[6]_INST_0_i_1_n_0\
    );
\frame_addr[6]_INST_0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => frame_addr0(7),
      I1 => logic_x(7),
      O => \frame_addr[6]_INST_0_i_2_n_0\
    );
\frame_addr[6]_INST_0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => v_cnt_reg(1),
      I1 => logic_x(6),
      O => \frame_addr[6]_INST_0_i_3_n_0\
    );
\h_cnt[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000007777777F"
    )
        port map (
      I0 => logic_x(7),
      I1 => logic_x(8),
      I2 => logic_x(6),
      I3 => \^frame_addr\(5),
      I4 => \^frame_addr\(4),
      I5 => \h_cnt_reg_n_0_[0]\,
      O => p_0_in(0)
    );
\h_cnt[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \h_cnt[4]_i_2_n_0\,
      I1 => \h_cnt_reg_n_0_[0]\,
      I2 => \^frame_addr\(0),
      O => p_0_in(1)
    );
\h_cnt[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2A80"
    )
        port map (
      I0 => \h_cnt[4]_i_2_n_0\,
      I1 => \^frame_addr\(0),
      I2 => \h_cnt_reg_n_0_[0]\,
      I3 => \^frame_addr\(1),
      O => p_0_in(2)
    );
\h_cnt[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2AAA8000"
    )
        port map (
      I0 => \h_cnt[4]_i_2_n_0\,
      I1 => \^frame_addr\(1),
      I2 => \h_cnt_reg_n_0_[0]\,
      I3 => \^frame_addr\(0),
      I4 => \^frame_addr\(2),
      O => p_0_in(3)
    );
\h_cnt[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAA80000000"
    )
        port map (
      I0 => \h_cnt[4]_i_2_n_0\,
      I1 => \^frame_addr\(2),
      I2 => \^frame_addr\(0),
      I3 => \h_cnt_reg_n_0_[0]\,
      I4 => \^frame_addr\(1),
      I5 => \^frame_addr\(3),
      O => p_0_in(4)
    );
\h_cnt[4]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"01FFFFFF"
    )
        port map (
      I0 => \^frame_addr\(4),
      I1 => \^frame_addr\(5),
      I2 => logic_x(6),
      I3 => logic_x(8),
      I4 => logic_x(7),
      O => \h_cnt[4]_i_2_n_0\
    );
\h_cnt[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2A15"
    )
        port map (
      I0 => \h_cnt[6]_i_2_n_0\,
      I1 => logic_x(8),
      I2 => logic_x(7),
      I3 => \^frame_addr\(4),
      O => p_0_in(5)
    );
\h_cnt[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0BBB0444"
    )
        port map (
      I0 => \h_cnt[6]_i_2_n_0\,
      I1 => \^frame_addr\(4),
      I2 => logic_x(8),
      I3 => logic_x(7),
      I4 => \^frame_addr\(5),
      O => p_0_in(6)
    );
\h_cnt[6]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => \^frame_addr\(2),
      I1 => \^frame_addr\(0),
      I2 => \h_cnt_reg_n_0_[0]\,
      I3 => \^frame_addr\(1),
      I4 => \^frame_addr\(3),
      O => \h_cnt[6]_i_2_n_0\
    );
\h_cnt[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00DFDFDF00202020"
    )
        port map (
      I0 => \^frame_addr\(4),
      I1 => \h_cnt[6]_i_2_n_0\,
      I2 => \^frame_addr\(5),
      I3 => logic_x(8),
      I4 => logic_x(7),
      I5 => logic_x(6),
      O => p_0_in(7)
    );
\h_cnt[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"555715550000C000"
    )
        port map (
      I0 => logic_x(8),
      I1 => logic_x(6),
      I2 => \^frame_addr\(4),
      I3 => \^frame_addr\(5),
      I4 => \h_cnt[6]_i_2_n_0\,
      I5 => logic_x(7),
      O => p_0_in(8)
    );
\h_cnt[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5557555500008000"
    )
        port map (
      I0 => logic_x(7),
      I1 => logic_x(6),
      I2 => \^frame_addr\(4),
      I3 => \^frame_addr\(5),
      I4 => \h_cnt[6]_i_2_n_0\,
      I5 => logic_x(8),
      O => p_0_in(9)
    );
\h_cnt_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => '1',
      CLR => reset,
      D => p_0_in(0),
      Q => \h_cnt_reg_n_0_[0]\
    );
\h_cnt_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => '1',
      CLR => reset,
      D => p_0_in(1),
      Q => \^frame_addr\(0)
    );
\h_cnt_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => '1',
      CLR => reset,
      D => p_0_in(2),
      Q => \^frame_addr\(1)
    );
\h_cnt_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => '1',
      CLR => reset,
      D => p_0_in(3),
      Q => \^frame_addr\(2)
    );
\h_cnt_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => '1',
      CLR => reset,
      D => p_0_in(4),
      Q => \^frame_addr\(3)
    );
\h_cnt_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => '1',
      CLR => reset,
      D => p_0_in(5),
      Q => \^frame_addr\(4)
    );
\h_cnt_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => '1',
      CLR => reset,
      D => p_0_in(6),
      Q => \^frame_addr\(5)
    );
\h_cnt_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => '1',
      CLR => reset,
      D => p_0_in(7),
      Q => logic_x(6)
    );
\h_cnt_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => '1',
      CLR => reset,
      D => p_0_in(8),
      Q => logic_x(7)
    );
\h_cnt_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => '1',
      CLR => reset,
      D => p_0_in(9),
      Q => logic_x(8)
    );
\hsync_delay[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FDDDDDDFFFFFFFFF"
    )
        port map (
      I0 => logic_x(8),
      I1 => logic_x(7),
      I2 => \^frame_addr\(3),
      I3 => \^frame_addr\(4),
      I4 => \^frame_addr\(5),
      I5 => logic_x(6),
      O => p_1_out(0)
    );
\hsync_delay_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => pix_clk,
      CE => '1',
      D => p_1_out(0),
      Q => hsync_delay(0),
      R => '0'
    );
\hsync_delay_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pix_clk,
      CE => '1',
      D => hsync_delay(0),
      Q => hsync,
      R => '0'
    );
\v_cnt[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \v_cnt[1]_i_2_n_0\,
      I1 => \v_cnt_reg_n_0_[0]\,
      O => \p_0_in__0\(0)
    );
\v_cnt[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \v_cnt[1]_i_2_n_0\,
      I1 => \v_cnt_reg_n_0_[0]\,
      I2 => v_cnt_reg(1),
      O => \p_0_in__0\(1)
    );
\v_cnt[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000002AFFFFFFFF"
    )
        port map (
      I0 => \v_cnt[1]_i_3_n_0\,
      I1 => v_cnt_reg(3),
      I2 => v_cnt_reg(2),
      I3 => v_cnt_reg(8),
      I4 => v_cnt_reg(7),
      I5 => v_cnt_reg(9),
      O => \v_cnt[1]_i_2_n_0\
    );
\v_cnt[1]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => v_cnt_reg(6),
      I1 => v_cnt_reg(5),
      I2 => v_cnt_reg(4),
      O => \v_cnt[1]_i_3_n_0\
    );
\v_cnt[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00CFCFCFAA000000"
    )
        port map (
      I0 => \v_cnt[3]_i_2_n_0\,
      I1 => \v_cnt[2]_i_2_n_0\,
      I2 => v_cnt_reg(9),
      I3 => v_cnt_reg(1),
      I4 => \v_cnt_reg_n_0_[0]\,
      I5 => v_cnt_reg(2),
      O => \p_0_in__0\(2)
    );
\v_cnt[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => v_cnt_reg(5),
      I1 => v_cnt_reg(6),
      I2 => v_cnt_reg(3),
      I3 => v_cnt_reg(4),
      I4 => v_cnt_reg(8),
      I5 => v_cnt_reg(7),
      O => \v_cnt[2]_i_2_n_0\
    );
\v_cnt[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0CC050D050D050D0"
    )
        port map (
      I0 => v_cnt_reg(9),
      I1 => \v_cnt[3]_i_2_n_0\,
      I2 => v_cnt_reg(3),
      I3 => v_cnt_reg(2),
      I4 => v_cnt_reg(1),
      I5 => \v_cnt_reg_n_0_[0]\,
      O => \p_0_in__0\(3)
    );
\v_cnt[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000001FFFFFFFF"
    )
        port map (
      I0 => v_cnt_reg(7),
      I1 => v_cnt_reg(8),
      I2 => v_cnt_reg(6),
      I3 => v_cnt_reg(5),
      I4 => v_cnt_reg(4),
      I5 => v_cnt_reg(9),
      O => \v_cnt[3]_i_2_n_0\
    );
\v_cnt[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000007FFF8000"
    )
        port map (
      I0 => v_cnt_reg(1),
      I1 => \v_cnt_reg_n_0_[0]\,
      I2 => v_cnt_reg(3),
      I3 => v_cnt_reg(2),
      I4 => v_cnt_reg(4),
      I5 => v_cnt_reg(9),
      O => \p_0_in__0\(4)
    );
\v_cnt[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000A6AAAAAA"
    )
        port map (
      I0 => v_cnt_reg(5),
      I1 => v_cnt_reg(4),
      I2 => \v_cnt[5]_i_2_n_0\,
      I3 => v_cnt_reg(3),
      I4 => v_cnt_reg(2),
      I5 => v_cnt_reg(9),
      O => \p_0_in__0\(5)
    );
\v_cnt[5]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \v_cnt_reg_n_0_[0]\,
      I1 => v_cnt_reg(1),
      O => \v_cnt[5]_i_2_n_0\
    );
\v_cnt[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000CC6C"
    )
        port map (
      I0 => v_cnt_reg(5),
      I1 => v_cnt_reg(6),
      I2 => v_cnt_reg(4),
      I3 => \v_cnt[7]_i_2_n_0\,
      I4 => v_cnt_reg(9),
      O => \p_0_in__0\(6)
    );
\v_cnt[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000F0F078F0"
    )
        port map (
      I0 => v_cnt_reg(5),
      I1 => v_cnt_reg(6),
      I2 => v_cnt_reg(7),
      I3 => v_cnt_reg(4),
      I4 => \v_cnt[7]_i_2_n_0\,
      I5 => v_cnt_reg(9),
      O => \p_0_in__0\(7)
    );
\v_cnt[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => v_cnt_reg(1),
      I1 => \v_cnt_reg_n_0_[0]\,
      I2 => v_cnt_reg(3),
      I3 => v_cnt_reg(2),
      O => \v_cnt[7]_i_2_n_0\
    );
\v_cnt[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FF007F80"
    )
        port map (
      I0 => v_cnt_reg(6),
      I1 => v_cnt_reg(5),
      I2 => v_cnt_reg(7),
      I3 => v_cnt_reg(8),
      I4 => \v_cnt[8]_i_2_n_0\,
      I5 => v_cnt_reg(9),
      O => \p_0_in__0\(8)
    );
\v_cnt[8]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => v_cnt_reg(2),
      I1 => v_cnt_reg(3),
      I2 => \v_cnt_reg_n_0_[0]\,
      I3 => v_cnt_reg(1),
      I4 => v_cnt_reg(4),
      O => \v_cnt[8]_i_2_n_0\
    );
\v_cnt[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFD000000000000"
    )
        port map (
      I0 => \h_cnt[6]_i_2_n_0\,
      I1 => \^frame_addr\(5),
      I2 => \^frame_addr\(4),
      I3 => logic_x(6),
      I4 => logic_x(8),
      I5 => logic_x(7),
      O => sel
    );
\v_cnt[9]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"70FF7070"
    )
        port map (
      I0 => v_cnt_reg(2),
      I1 => v_cnt_reg(3),
      I2 => \v_cnt[9]_i_3_n_0\,
      I3 => \vsync_delay[0]_i_2_n_0\,
      I4 => \v_cnt[9]_i_4_n_0\,
      O => \p_0_in__0\(9)
    );
\v_cnt[9]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000100000000"
    )
        port map (
      I0 => v_cnt_reg(6),
      I1 => v_cnt_reg(7),
      I2 => v_cnt_reg(4),
      I3 => v_cnt_reg(5),
      I4 => v_cnt_reg(8),
      I5 => v_cnt_reg(9),
      O => \v_cnt[9]_i_3_n_0\
    );
\v_cnt[9]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000080000000"
    )
        port map (
      I0 => v_cnt_reg(4),
      I1 => v_cnt_reg(1),
      I2 => \v_cnt_reg_n_0_[0]\,
      I3 => v_cnt_reg(3),
      I4 => v_cnt_reg(2),
      I5 => v_cnt_reg(9),
      O => \v_cnt[9]_i_4_n_0\
    );
\v_cnt_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => sel,
      CLR => reset,
      D => \p_0_in__0\(0),
      Q => \v_cnt_reg_n_0_[0]\
    );
\v_cnt_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => sel,
      CLR => reset,
      D => \p_0_in__0\(1),
      Q => v_cnt_reg(1)
    );
\v_cnt_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => sel,
      CLR => reset,
      D => \p_0_in__0\(2),
      Q => v_cnt_reg(2)
    );
\v_cnt_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => sel,
      CLR => reset,
      D => \p_0_in__0\(3),
      Q => v_cnt_reg(3)
    );
\v_cnt_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => sel,
      CLR => reset,
      D => \p_0_in__0\(4),
      Q => v_cnt_reg(4)
    );
\v_cnt_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => sel,
      CLR => reset,
      D => \p_0_in__0\(5),
      Q => v_cnt_reg(5)
    );
\v_cnt_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => sel,
      CLR => reset,
      D => \p_0_in__0\(6),
      Q => v_cnt_reg(6)
    );
\v_cnt_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => sel,
      CLR => reset,
      D => \p_0_in__0\(7),
      Q => v_cnt_reg(7)
    );
\v_cnt_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => sel,
      CLR => reset,
      D => \p_0_in__0\(8),
      Q => v_cnt_reg(8)
    );
\v_cnt_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => pix_clk,
      CE => sel,
      CLR => reset,
      D => \p_0_in__0\(9),
      Q => v_cnt_reg(9)
    );
\vga_rgb[0]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \video_on_delay_reg_n_0_[1]\,
      I1 => frame_pixel(0),
      O => vga_rgb(0)
    );
\vga_rgb[10]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \video_on_delay_reg_n_0_[1]\,
      I1 => frame_pixel(10),
      O => vga_rgb(10)
    );
\vga_rgb[11]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \video_on_delay_reg_n_0_[1]\,
      I1 => frame_pixel(11),
      O => vga_rgb(11)
    );
\vga_rgb[1]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \video_on_delay_reg_n_0_[1]\,
      I1 => frame_pixel(1),
      O => vga_rgb(1)
    );
\vga_rgb[2]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \video_on_delay_reg_n_0_[1]\,
      I1 => frame_pixel(2),
      O => vga_rgb(2)
    );
\vga_rgb[3]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \video_on_delay_reg_n_0_[1]\,
      I1 => frame_pixel(3),
      O => vga_rgb(3)
    );
\vga_rgb[4]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \video_on_delay_reg_n_0_[1]\,
      I1 => frame_pixel(4),
      O => vga_rgb(4)
    );
\vga_rgb[5]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \video_on_delay_reg_n_0_[1]\,
      I1 => frame_pixel(5),
      O => vga_rgb(5)
    );
\vga_rgb[6]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \video_on_delay_reg_n_0_[1]\,
      I1 => frame_pixel(6),
      O => vga_rgb(6)
    );
\vga_rgb[7]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \video_on_delay_reg_n_0_[1]\,
      I1 => frame_pixel(7),
      O => vga_rgb(7)
    );
\vga_rgb[8]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \video_on_delay_reg_n_0_[1]\,
      I1 => frame_pixel(8),
      O => vga_rgb(8)
    );
\vga_rgb[9]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \video_on_delay_reg_n_0_[1]\,
      I1 => frame_pixel(9),
      O => vga_rgb(9)
    );
\video_on_delay[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"01550000"
    )
        port map (
      I0 => v_cnt_reg(9),
      I1 => logic_x(7),
      I2 => logic_x(6),
      I3 => logic_x(8),
      I4 => \vsync_delay[0]_i_2_n_0\,
      O => \video_on_delay[0]_i_1_n_0\
    );
\video_on_delay_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => pix_clk,
      CE => '1',
      D => \video_on_delay[0]_i_1_n_0\,
      Q => \video_on_delay_reg_n_0_[0]\,
      R => '0'
    );
\video_on_delay_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pix_clk,
      CE => '1',
      D => \video_on_delay_reg_n_0_[0]\,
      Q => \video_on_delay_reg_n_0_[1]\,
      R => '0'
    );
\vsync_delay[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFEFFFFFF"
    )
        port map (
      I0 => v_cnt_reg(4),
      I1 => v_cnt_reg(9),
      I2 => v_cnt_reg(2),
      I3 => v_cnt_reg(1),
      I4 => v_cnt_reg(3),
      I5 => \vsync_delay[0]_i_2_n_0\,
      O => \vsync_delay[0]_i_1_n_0\
    );
\vsync_delay[0]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => v_cnt_reg(7),
      I1 => v_cnt_reg(5),
      I2 => v_cnt_reg(6),
      I3 => v_cnt_reg(8),
      O => \vsync_delay[0]_i_2_n_0\
    );
\vsync_delay_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => pix_clk,
      CE => '1',
      D => \vsync_delay[0]_i_1_n_0\,
      Q => vsync_delay(0),
      R => '0'
    );
\vsync_delay_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => pix_clk,
      CE => '1',
      D => vsync_delay(0),
      Q => vsync,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ov7670_top_vga_controller_0_0 is
  port (
    pix_clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    hsync : out STD_LOGIC;
    vsync : out STD_LOGIC;
    vga_rgb : out STD_LOGIC_VECTOR ( 11 downto 0 );
    frame_addr : out STD_LOGIC_VECTOR ( 16 downto 0 );
    frame_pixel : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of ov7670_top_vga_controller_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of ov7670_top_vga_controller_0_0 : entity is "ov7670_top_vga_controller_0_0,vga_controller,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of ov7670_top_vga_controller_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of ov7670_top_vga_controller_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of ov7670_top_vga_controller_0_0 : entity is "vga_controller,Vivado 2025.2";
end ov7670_top_vga_controller_0_0;

architecture STRUCTURE of ov7670_top_vga_controller_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of pix_clk : signal is "xilinx.com:signal:clock:1.0 pix_clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of pix_clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of pix_clk : signal is "XIL_INTERFACENAME pix_clk, ASSOCIATED_RESET reset, FREQ_HZ 25175644, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of reset : signal is "xilinx.com:signal:reset:1.0 reset RST";
  attribute X_INTERFACE_MODE of reset : signal is "slave";
  attribute X_INTERFACE_PARAMETER of reset : signal is "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
begin
inst: entity work.ov7670_top_vga_controller_0_0_vga_controller
     port map (
      frame_addr(16 downto 0) => frame_addr(16 downto 0),
      frame_pixel(11 downto 0) => frame_pixel(11 downto 0),
      hsync => hsync,
      pix_clk => pix_clk,
      reset => reset,
      vga_rgb(11 downto 0) => vga_rgb(11 downto 0),
      vsync => vsync
    );
end STRUCTURE;
