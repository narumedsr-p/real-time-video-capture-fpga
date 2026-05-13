-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Tue May 12 13:27:48 2026
-- Host        : LAPTOP-L8V7HB55 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               d:/Chula/hwsyn/Project_fin/Real-Time-Video-Capture-FPGA/real-time-video-capture-fpga.gen/sources_1/bd/ov7670_top/ip/ov7670_top_image_filter_0_0/ov7670_top_image_filter_0_0_sim_netlist.vhdl
-- Design      : ov7670_top_image_filter_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ov7670_top_image_filter_0_0 is
  port (
    i_pixel : in STD_LOGIC_VECTOR ( 11 downto 0 );
    mode : in STD_LOGIC_VECTOR ( 1 downto 0 );
    o_pixel : out STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of ov7670_top_image_filter_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of ov7670_top_image_filter_0_0 : entity is "ov7670_top_image_filter_0_0,image_filter,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of ov7670_top_image_filter_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of ov7670_top_image_filter_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of ov7670_top_image_filter_0_0 : entity is "image_filter,Vivado 2025.2";
end ov7670_top_image_filter_0_0;

architecture STRUCTURE of ov7670_top_image_filter_0_0 is
  signal gray : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal gray0 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \o_pixel[11]_INST_0_i_10_n_0\ : STD_LOGIC;
  signal \o_pixel[11]_INST_0_i_11_n_0\ : STD_LOGIC;
  signal \o_pixel[11]_INST_0_i_12_n_0\ : STD_LOGIC;
  signal \o_pixel[11]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \o_pixel[11]_INST_0_i_7_n_0\ : STD_LOGIC;
  signal \o_pixel[11]_INST_0_i_8_n_0\ : STD_LOGIC;
  signal \o_pixel[11]_INST_0_i_9_n_0\ : STD_LOGIC;
  signal \o_pixel[8]_INST_0_i_1_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \o_pixel[11]_INST_0_i_10\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \o_pixel[11]_INST_0_i_11\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \o_pixel[11]_INST_0_i_12\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \o_pixel[11]_INST_0_i_5\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \o_pixel[11]_INST_0_i_7\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \o_pixel[11]_INST_0_i_8\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \o_pixel[8]_INST_0_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \o_pixel[9]_INST_0_i_1\ : label is "soft_lutpair0";
begin
\o_pixel[0]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0E0CCCC00FFFF00"
    )
        port map (
      I0 => \o_pixel[8]_INST_0_i_1_n_0\,
      I1 => gray(0),
      I2 => gray(3),
      I3 => i_pixel(0),
      I4 => mode(1),
      I5 => mode(0),
      O => o_pixel(0)
    );
\o_pixel[10]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C0C0AAAA00FFFF00"
    )
        port map (
      I0 => gray(2),
      I1 => \o_pixel[11]_INST_0_i_1_n_0\,
      I2 => gray(3),
      I3 => i_pixel(10),
      I4 => mode(1),
      I5 => mode(0),
      O => o_pixel(10)
    );
\o_pixel[10]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BADB5D455D4524A2"
    )
        port map (
      I0 => \o_pixel[11]_INST_0_i_7_n_0\,
      I1 => \o_pixel[11]_INST_0_i_8_n_0\,
      I2 => \o_pixel[11]_INST_0_i_9_n_0\,
      I3 => \o_pixel[11]_INST_0_i_10_n_0\,
      I4 => \o_pixel[11]_INST_0_i_11_n_0\,
      I5 => \o_pixel[11]_INST_0_i_12_n_0\,
      O => gray(2)
    );
\o_pixel[11]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88CC0FF0"
    )
        port map (
      I0 => \o_pixel[11]_INST_0_i_1_n_0\,
      I1 => gray(3),
      I2 => i_pixel(11),
      I3 => mode(1),
      I4 => mode(0),
      O => o_pixel(11)
    );
\o_pixel[11]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFF8FF3FFF3FFFF8"
    )
        port map (
      I0 => gray0(0),
      I1 => gray0(1),
      I2 => gray0(2),
      I3 => gray(2),
      I4 => gray(3),
      I5 => gray0(3),
      O => \o_pixel[11]_INST_0_i_1_n_0\
    );
\o_pixel[11]_INST_0_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => i_pixel(9),
      I1 => i_pixel(5),
      I2 => i_pixel(1),
      O => \o_pixel[11]_INST_0_i_10_n_0\
    );
\o_pixel[11]_INST_0_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => i_pixel(10),
      I1 => i_pixel(6),
      I2 => i_pixel(2),
      O => \o_pixel[11]_INST_0_i_11_n_0\
    );
\o_pixel[11]_INST_0_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => i_pixel(7),
      I1 => i_pixel(3),
      I2 => i_pixel(11),
      O => \o_pixel[11]_INST_0_i_12_n_0\
    );
\o_pixel[11]_INST_0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFAEAAAAAAAA8A08"
    )
        port map (
      I0 => \o_pixel[11]_INST_0_i_7_n_0\,
      I1 => \o_pixel[11]_INST_0_i_8_n_0\,
      I2 => \o_pixel[11]_INST_0_i_9_n_0\,
      I3 => \o_pixel[11]_INST_0_i_10_n_0\,
      I4 => \o_pixel[11]_INST_0_i_11_n_0\,
      I5 => \o_pixel[11]_INST_0_i_12_n_0\,
      O => gray(3)
    );
\o_pixel[11]_INST_0_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => i_pixel(8),
      I1 => i_pixel(4),
      I2 => i_pixel(0),
      O => gray0(0)
    );
\o_pixel[11]_INST_0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"17E8E817E81717E8"
    )
        port map (
      I0 => i_pixel(0),
      I1 => i_pixel(4),
      I2 => i_pixel(8),
      I3 => i_pixel(9),
      I4 => i_pixel(1),
      I5 => i_pixel(5),
      O => gray0(1)
    );
\o_pixel[11]_INST_0_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66696999"
    )
        port map (
      I0 => \o_pixel[11]_INST_0_i_9_n_0\,
      I1 => \o_pixel[11]_INST_0_i_8_n_0\,
      I2 => i_pixel(9),
      I3 => i_pixel(5),
      I4 => i_pixel(1),
      O => gray0(2)
    );
\o_pixel[11]_INST_0_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9A595965596565A6"
    )
        port map (
      I0 => \o_pixel[11]_INST_0_i_12_n_0\,
      I1 => \o_pixel[11]_INST_0_i_10_n_0\,
      I2 => \o_pixel[11]_INST_0_i_9_n_0\,
      I3 => i_pixel(10),
      I4 => i_pixel(6),
      I5 => i_pixel(2),
      O => gray0(3)
    );
\o_pixel[11]_INST_0_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => i_pixel(11),
      I1 => i_pixel(7),
      I2 => i_pixel(3),
      O => \o_pixel[11]_INST_0_i_7_n_0\
    );
\o_pixel[11]_INST_0_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => i_pixel(10),
      I1 => i_pixel(6),
      I2 => i_pixel(2),
      O => \o_pixel[11]_INST_0_i_8_n_0\
    );
\o_pixel[11]_INST_0_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"696969FF69FFFFFF"
    )
        port map (
      I0 => i_pixel(9),
      I1 => i_pixel(1),
      I2 => i_pixel(5),
      I3 => i_pixel(0),
      I4 => i_pixel(4),
      I5 => i_pixel(8),
      O => \o_pixel[11]_INST_0_i_9_n_0\
    );
\o_pixel[1]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C0C0AAAA00FFFF00"
    )
        port map (
      I0 => gray(1),
      I1 => \o_pixel[11]_INST_0_i_1_n_0\,
      I2 => gray(3),
      I3 => i_pixel(1),
      I4 => mode(1),
      I5 => mode(0),
      O => o_pixel(1)
    );
\o_pixel[2]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C0C0AAAA00FFFF00"
    )
        port map (
      I0 => gray(2),
      I1 => \o_pixel[11]_INST_0_i_1_n_0\,
      I2 => gray(3),
      I3 => i_pixel(2),
      I4 => mode(1),
      I5 => mode(0),
      O => o_pixel(2)
    );
\o_pixel[3]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88CC0FF0"
    )
        port map (
      I0 => \o_pixel[11]_INST_0_i_1_n_0\,
      I1 => gray(3),
      I2 => i_pixel(3),
      I3 => mode(1),
      I4 => mode(0),
      O => o_pixel(3)
    );
\o_pixel[4]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0E0CCCC00FFFF00"
    )
        port map (
      I0 => \o_pixel[8]_INST_0_i_1_n_0\,
      I1 => gray(0),
      I2 => gray(3),
      I3 => i_pixel(4),
      I4 => mode(1),
      I5 => mode(0),
      O => o_pixel(4)
    );
\o_pixel[5]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C0C0AAAA00FFFF00"
    )
        port map (
      I0 => gray(1),
      I1 => \o_pixel[11]_INST_0_i_1_n_0\,
      I2 => gray(3),
      I3 => i_pixel(5),
      I4 => mode(1),
      I5 => mode(0),
      O => o_pixel(5)
    );
\o_pixel[6]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C0C0AAAA00FFFF00"
    )
        port map (
      I0 => gray(2),
      I1 => \o_pixel[11]_INST_0_i_1_n_0\,
      I2 => gray(3),
      I3 => i_pixel(6),
      I4 => mode(1),
      I5 => mode(0),
      O => o_pixel(6)
    );
\o_pixel[7]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88CC0FF0"
    )
        port map (
      I0 => \o_pixel[11]_INST_0_i_1_n_0\,
      I1 => gray(3),
      I2 => i_pixel(7),
      I3 => mode(1),
      I4 => mode(0),
      O => o_pixel(7)
    );
\o_pixel[8]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0E0CCCC00FFFF00"
    )
        port map (
      I0 => \o_pixel[8]_INST_0_i_1_n_0\,
      I1 => gray(0),
      I2 => gray(3),
      I3 => i_pixel(8),
      I4 => mode(1),
      I5 => mode(0),
      O => o_pixel(8)
    );
\o_pixel[8]_INST_0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF8338"
    )
        port map (
      I0 => gray0(1),
      I1 => gray0(2),
      I2 => gray0(3),
      I3 => gray(3),
      I4 => gray(2),
      O => \o_pixel[8]_INST_0_i_1_n_0\
    );
\o_pixel[8]_INST_0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F00F9FF690060FF0"
    )
        port map (
      I0 => gray0(3),
      I1 => gray(3),
      I2 => gray(2),
      I3 => gray0(2),
      I4 => gray0(1),
      I5 => gray0(0),
      O => gray(0)
    );
\o_pixel[9]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C0C0AAAA00FFFF00"
    )
        port map (
      I0 => gray(1),
      I1 => \o_pixel[11]_INST_0_i_1_n_0\,
      I2 => gray(3),
      I3 => i_pixel(9),
      I4 => mode(1),
      I5 => mode(0),
      O => o_pixel(9)
    );
\o_pixel[9]_INST_0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"C3BE823C"
    )
        port map (
      I0 => gray(2),
      I1 => gray(3),
      I2 => gray0(3),
      I3 => gray0(2),
      I4 => gray0(1),
      O => gray(1)
    );
end STRUCTURE;
