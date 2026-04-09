-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
-- Date        : Thu Apr  9 22:10:14 2026
-- Host        : iHC-ITUHQ5107 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/usEr/Desktop/project_1/project_1.gen/sources_1/bd/ov7670_top/ip/ov7670_top_ov7670_capture_0_0/ov7670_top_ov7670_capture_0_0_sim_netlist.vhdl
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
    addr : out STD_LOGIC_VECTOR ( 16 downto 0 );
    we : out STD_LOGIC;
    href : in STD_LOGIC;
    vsync : in STD_LOGIC;
    d : in STD_LOGIC_VECTOR ( 7 downto 0 );
    pclk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of ov7670_top_ov7670_capture_0_0_ov7670_capture : entity is "ov7670_capture";
end ov7670_top_ov7670_capture_0_0_ov7670_capture;

architecture STRUCTURE of ov7670_top_ov7670_capture_0_0_ov7670_capture is
  signal \^addr\ : STD_LOGIC_VECTOR ( 16 downto 0 );
  signal \addr[16]_i_1_n_0\ : STD_LOGIC;
  signal \addr[3]_i_2_n_0\ : STD_LOGIC;
  signal \addr_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \addr_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \addr_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \addr_reg[11]_i_1_n_4\ : STD_LOGIC;
  signal \addr_reg[11]_i_1_n_5\ : STD_LOGIC;
  signal \addr_reg[11]_i_1_n_6\ : STD_LOGIC;
  signal \addr_reg[11]_i_1_n_7\ : STD_LOGIC;
  signal \addr_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \addr_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \addr_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \addr_reg[15]_i_1_n_4\ : STD_LOGIC;
  signal \addr_reg[15]_i_1_n_5\ : STD_LOGIC;
  signal \addr_reg[15]_i_1_n_6\ : STD_LOGIC;
  signal \addr_reg[15]_i_1_n_7\ : STD_LOGIC;
  signal \addr_reg[16]_i_2_n_7\ : STD_LOGIC;
  signal \addr_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \addr_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \addr_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \addr_reg[3]_i_1_n_4\ : STD_LOGIC;
  signal \addr_reg[3]_i_1_n_5\ : STD_LOGIC;
  signal \addr_reg[3]_i_1_n_6\ : STD_LOGIC;
  signal \addr_reg[3]_i_1_n_7\ : STD_LOGIC;
  signal \addr_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \addr_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \addr_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \addr_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \addr_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \addr_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \addr_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal d_latch : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \d_latch[3]_i_1_n_0\ : STD_LOGIC;
  signal \dout[11]_i_1_n_0\ : STD_LOGIC;
  signal \dout[11]_i_2_n_0\ : STD_LOGIC;
  signal we_i_1_n_0 : STD_LOGIC;
  signal wr_hold : STD_LOGIC;
  signal \NLW_addr_reg[16]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_addr_reg[16]_i_2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \addr_reg[11]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \addr_reg[15]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \addr_reg[16]_i_2\ : label is 11;
  attribute ADDER_THRESHOLD of \addr_reg[3]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \addr_reg[7]_i_1\ : label is 11;
begin
  addr(16 downto 0) <= \^addr\(16 downto 0);
\addr[16]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => href,
      I1 => wr_hold,
      O => \addr[16]_i_1_n_0\
    );
\addr[3]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^addr\(0),
      O => \addr[3]_i_2_n_0\
    );
\addr_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[3]_i_1_n_7\,
      Q => \^addr\(0),
      R => vsync
    );
\addr_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[11]_i_1_n_5\,
      Q => \^addr\(10),
      R => vsync
    );
\addr_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[11]_i_1_n_4\,
      Q => \^addr\(11),
      R => vsync
    );
\addr_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \addr_reg[7]_i_1_n_0\,
      CO(3) => \addr_reg[11]_i_1_n_0\,
      CO(2) => \addr_reg[11]_i_1_n_1\,
      CO(1) => \addr_reg[11]_i_1_n_2\,
      CO(0) => \addr_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \addr_reg[11]_i_1_n_4\,
      O(2) => \addr_reg[11]_i_1_n_5\,
      O(1) => \addr_reg[11]_i_1_n_6\,
      O(0) => \addr_reg[11]_i_1_n_7\,
      S(3 downto 0) => \^addr\(11 downto 8)
    );
\addr_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[15]_i_1_n_7\,
      Q => \^addr\(12),
      R => vsync
    );
\addr_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[15]_i_1_n_6\,
      Q => \^addr\(13),
      R => vsync
    );
\addr_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[15]_i_1_n_5\,
      Q => \^addr\(14),
      R => vsync
    );
\addr_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[15]_i_1_n_4\,
      Q => \^addr\(15),
      R => vsync
    );
\addr_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \addr_reg[11]_i_1_n_0\,
      CO(3) => \addr_reg[15]_i_1_n_0\,
      CO(2) => \addr_reg[15]_i_1_n_1\,
      CO(1) => \addr_reg[15]_i_1_n_2\,
      CO(0) => \addr_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \addr_reg[15]_i_1_n_4\,
      O(2) => \addr_reg[15]_i_1_n_5\,
      O(1) => \addr_reg[15]_i_1_n_6\,
      O(0) => \addr_reg[15]_i_1_n_7\,
      S(3 downto 0) => \^addr\(15 downto 12)
    );
\addr_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[16]_i_2_n_7\,
      Q => \^addr\(16),
      R => vsync
    );
\addr_reg[16]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \addr_reg[15]_i_1_n_0\,
      CO(3 downto 0) => \NLW_addr_reg[16]_i_2_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_addr_reg[16]_i_2_O_UNCONNECTED\(3 downto 1),
      O(0) => \addr_reg[16]_i_2_n_7\,
      S(3 downto 1) => B"000",
      S(0) => \^addr\(16)
    );
\addr_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[3]_i_1_n_6\,
      Q => \^addr\(1),
      R => vsync
    );
\addr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[3]_i_1_n_5\,
      Q => \^addr\(2),
      R => vsync
    );
\addr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[3]_i_1_n_4\,
      Q => \^addr\(3),
      R => vsync
    );
\addr_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \addr_reg[3]_i_1_n_0\,
      CO(2) => \addr_reg[3]_i_1_n_1\,
      CO(1) => \addr_reg[3]_i_1_n_2\,
      CO(0) => \addr_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \addr_reg[3]_i_1_n_4\,
      O(2) => \addr_reg[3]_i_1_n_5\,
      O(1) => \addr_reg[3]_i_1_n_6\,
      O(0) => \addr_reg[3]_i_1_n_7\,
      S(3 downto 1) => \^addr\(3 downto 1),
      S(0) => \addr[3]_i_2_n_0\
    );
\addr_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[7]_i_1_n_7\,
      Q => \^addr\(4),
      R => vsync
    );
\addr_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[7]_i_1_n_6\,
      Q => \^addr\(5),
      R => vsync
    );
\addr_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[7]_i_1_n_5\,
      Q => \^addr\(6),
      R => vsync
    );
\addr_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[7]_i_1_n_4\,
      Q => \^addr\(7),
      R => vsync
    );
\addr_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \addr_reg[3]_i_1_n_0\,
      CO(3) => \addr_reg[7]_i_1_n_0\,
      CO(2) => \addr_reg[7]_i_1_n_1\,
      CO(1) => \addr_reg[7]_i_1_n_2\,
      CO(0) => \addr_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \addr_reg[7]_i_1_n_4\,
      O(2) => \addr_reg[7]_i_1_n_5\,
      O(1) => \addr_reg[7]_i_1_n_6\,
      O(0) => \addr_reg[7]_i_1_n_7\,
      S(3 downto 0) => \^addr\(7 downto 4)
    );
\addr_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[11]_i_1_n_7\,
      Q => \^addr\(8),
      R => vsync
    );
\addr_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \addr[16]_i_1_n_0\,
      D => \addr_reg[11]_i_1_n_6\,
      Q => \^addr\(9),
      R => vsync
    );
\d_latch[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => wr_hold,
      I1 => href,
      I2 => vsync,
      O => \d_latch[3]_i_1_n_0\
    );
\d_latch_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \d_latch[3]_i_1_n_0\,
      D => d(0),
      Q => d_latch(0),
      R => '0'
    );
\d_latch_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \d_latch[3]_i_1_n_0\,
      D => d(1),
      Q => d_latch(1),
      R => '0'
    );
\d_latch_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \d_latch[3]_i_1_n_0\,
      D => d(2),
      Q => d_latch(2),
      R => '0'
    );
\d_latch_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \d_latch[3]_i_1_n_0\,
      D => d(3),
      Q => d_latch(3),
      R => '0'
    );
\dout[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => vsync,
      I1 => href,
      O => \dout[11]_i_1_n_0\
    );
\dout[11]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"0D"
    )
        port map (
      I0 => href,
      I1 => wr_hold,
      I2 => vsync,
      O => \dout[11]_i_2_n_0\
    );
\dout_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \dout[11]_i_2_n_0\,
      D => d(0),
      Q => dout(0),
      R => \dout[11]_i_1_n_0\
    );
\dout_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \dout[11]_i_2_n_0\,
      D => d_latch(2),
      Q => dout(10),
      R => \dout[11]_i_1_n_0\
    );
\dout_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \dout[11]_i_2_n_0\,
      D => d_latch(3),
      Q => dout(11),
      R => \dout[11]_i_1_n_0\
    );
\dout_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \dout[11]_i_2_n_0\,
      D => d(1),
      Q => dout(1),
      R => \dout[11]_i_1_n_0\
    );
\dout_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \dout[11]_i_2_n_0\,
      D => d(2),
      Q => dout(2),
      R => \dout[11]_i_1_n_0\
    );
\dout_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \dout[11]_i_2_n_0\,
      D => d(3),
      Q => dout(3),
      R => \dout[11]_i_1_n_0\
    );
\dout_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \dout[11]_i_2_n_0\,
      D => d(4),
      Q => dout(4),
      R => \dout[11]_i_1_n_0\
    );
\dout_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \dout[11]_i_2_n_0\,
      D => d(5),
      Q => dout(5),
      R => \dout[11]_i_1_n_0\
    );
\dout_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \dout[11]_i_2_n_0\,
      D => d(6),
      Q => dout(6),
      R => \dout[11]_i_1_n_0\
    );
\dout_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \dout[11]_i_2_n_0\,
      D => d(7),
      Q => dout(7),
      R => \dout[11]_i_1_n_0\
    );
\dout_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \dout[11]_i_2_n_0\,
      D => d_latch(0),
      Q => dout(8),
      R => \dout[11]_i_1_n_0\
    );
\dout_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => \dout[11]_i_2_n_0\,
      D => d_latch(1),
      Q => dout(9),
      R => \dout[11]_i_1_n_0\
    );
we_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => wr_hold,
      I1 => href,
      I2 => vsync,
      O => we_i_1_n_0
    );
we_reg: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => '1',
      D => we_i_1_n_0,
      Q => we,
      R => '0'
    );
wr_hold_reg: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => pclk,
      CE => '1',
      D => \d_latch[3]_i_1_n_0\,
      Q => wr_hold,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ov7670_top_ov7670_capture_0_0 is
  port (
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
  attribute X_CORE_INFO of ov7670_top_ov7670_capture_0_0 : entity is "ov7670_capture,Vivado 2025.1";
end ov7670_top_ov7670_capture_0_0;

architecture STRUCTURE of ov7670_top_ov7670_capture_0_0 is
begin
inst: entity work.ov7670_top_ov7670_capture_0_0_ov7670_capture
     port map (
      addr(16 downto 0) => addr(16 downto 0),
      d(7 downto 0) => d(7 downto 0),
      dout(11 downto 0) => dout(11 downto 0),
      href => href,
      pclk => pclk,
      vsync => vsync,
      we => we
    );
end STRUCTURE;
