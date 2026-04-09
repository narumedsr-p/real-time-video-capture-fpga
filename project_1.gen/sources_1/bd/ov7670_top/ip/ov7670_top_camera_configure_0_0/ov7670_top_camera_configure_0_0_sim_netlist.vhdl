-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
-- Date        : Thu Apr  9 22:51:53 2026
-- Host        : iHC-ITUHQ5107 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/usEr/Desktop/project_1/project_1.gen/sources_1/bd/ov7670_top/ip/ov7670_top_camera_configure_0_0/ov7670_top_camera_configure_0_0_sim_netlist.vhdl
-- Design      : ov7670_top_camera_configure_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ov7670_top_camera_configure_0_0_OV7670_config is
  port (
    FSM_state : out STD_LOGIC_VECTOR ( 1 downto 0 );
    done : out STD_LOGIC;
    SCCB_start : out STD_LOGIC;
    \rom_addr_reg[2]_0\ : out STD_LOGIC;
    \rom_addr_reg[3]_0\ : out STD_LOGIC;
    \rom_addr_reg[3]_1\ : out STD_LOGIC;
    \rom_addr_reg[1]_0\ : out STD_LOGIC;
    \rom_addr_reg[3]_2\ : out STD_LOGIC;
    \rom_addr_reg[3]_3\ : out STD_LOGIC;
    \rom_addr_reg[3]_4\ : out STD_LOGIC;
    \rom_addr_reg[0]_0\ : out STD_LOGIC;
    \rom_addr_reg[0]_1\ : out STD_LOGIC;
    \rom_addr_reg[3]_5\ : out STD_LOGIC;
    \rom_addr_reg[2]_1\ : out STD_LOGIC;
    \rom_addr_reg[3]_6\ : out STD_LOGIC;
    \rom_addr_reg[2]_2\ : out STD_LOGIC;
    \rom_addr_reg[0]_2\ : out STD_LOGIC;
    \rom_addr_reg[0]_3\ : out STD_LOGIC;
    \rom_addr_reg[3]_7\ : out STD_LOGIC;
    \FSM_state_reg[0]_0\ : out STD_LOGIC;
    \rom_addr_reg[5]_0\ : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 7 downto 0 );
    \SCCB_interface_data_reg[7]_0\ : out STD_LOGIC_VECTOR ( 7 downto 0 );
    clk : in STD_LOGIC;
    \FSM_state_reg[0]_1\ : in STD_LOGIC;
    \timer_reg[0]_0\ : in STD_LOGIC;
    \timer_reg[31]_0\ : in STD_LOGIC;
    SCCB_ready : in STD_LOGIC;
    \FSM_state_reg[1]_0\ : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    reset : in STD_LOGIC;
    \rom_addr_reg[0]_4\ : in STD_LOGIC;
    \timer_reg[31]_1\ : in STD_LOGIC;
    \timer_reg[0]_1\ : in STD_LOGIC;
    \timer_reg[6]_0\ : in STD_LOGIC;
    \timer_reg[6]_1\ : in STD_LOGIC;
    rom_dout : in STD_LOGIC_VECTOR ( 15 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of ov7670_top_camera_configure_0_0_OV7670_config : entity is "OV7670_config";
end ov7670_top_camera_configure_0_0_OV7670_config;

architecture STRUCTURE of ov7670_top_camera_configure_0_0_OV7670_config is
  signal \^fsm_state\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \FSM_state[1]_i_10_n_0\ : STD_LOGIC;
  signal \FSM_state[1]_i_11_n_0\ : STD_LOGIC;
  signal \FSM_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_state[1]_i_2__0_n_0\ : STD_LOGIC;
  signal \FSM_state[1]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_state[1]_i_5_n_0\ : STD_LOGIC;
  signal \FSM_state[1]_i_6_n_0\ : STD_LOGIC;
  signal \FSM_state[1]_i_7_n_0\ : STD_LOGIC;
  signal \FSM_state[1]_i_8_n_0\ : STD_LOGIC;
  signal \FSM_state[1]_i_9_n_0\ : STD_LOGIC;
  signal SCCB_interface_start_i_1_n_0 : STD_LOGIC;
  signal \^sccb_start\ : STD_LOGIC;
  signal data0 : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \^done\ : STD_LOGIC;
  signal done_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal rom_addr : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \rom_addr[0]_i_1_n_0\ : STD_LOGIC;
  signal \rom_addr[7]_i_1_n_0\ : STD_LOGIC;
  signal \rom_addr[7]_i_2_n_0\ : STD_LOGIC;
  signal \rom_addr[7]_i_5_n_0\ : STD_LOGIC;
  signal \rom_addr[7]_i_6_n_0\ : STD_LOGIC;
  signal timer : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \timer1_carry__0_i_1__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__0_i_2__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__0_i_3__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__0_i_4__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__0_n_1\ : STD_LOGIC;
  signal \timer1_carry__0_n_2\ : STD_LOGIC;
  signal \timer1_carry__0_n_3\ : STD_LOGIC;
  signal \timer1_carry__1_i_1__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__1_i_2__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__1_i_3__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__1_i_4__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__1_n_0\ : STD_LOGIC;
  signal \timer1_carry__1_n_1\ : STD_LOGIC;
  signal \timer1_carry__1_n_2\ : STD_LOGIC;
  signal \timer1_carry__1_n_3\ : STD_LOGIC;
  signal \timer1_carry__2_i_1__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__2_i_2__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__2_i_3__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__2_i_4__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__2_n_0\ : STD_LOGIC;
  signal \timer1_carry__2_n_1\ : STD_LOGIC;
  signal \timer1_carry__2_n_2\ : STD_LOGIC;
  signal \timer1_carry__2_n_3\ : STD_LOGIC;
  signal \timer1_carry__3_i_1__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__3_i_2__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__3_i_3__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__3_i_4__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__3_n_0\ : STD_LOGIC;
  signal \timer1_carry__3_n_1\ : STD_LOGIC;
  signal \timer1_carry__3_n_2\ : STD_LOGIC;
  signal \timer1_carry__3_n_3\ : STD_LOGIC;
  signal \timer1_carry__4_i_1__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__4_i_2__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__4_i_3__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__4_i_4__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__4_n_0\ : STD_LOGIC;
  signal \timer1_carry__4_n_1\ : STD_LOGIC;
  signal \timer1_carry__4_n_2\ : STD_LOGIC;
  signal \timer1_carry__4_n_3\ : STD_LOGIC;
  signal \timer1_carry__5_i_1__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__5_i_2__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__5_i_3__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__5_i_4__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__5_n_0\ : STD_LOGIC;
  signal \timer1_carry__5_n_1\ : STD_LOGIC;
  signal \timer1_carry__5_n_2\ : STD_LOGIC;
  signal \timer1_carry__5_n_3\ : STD_LOGIC;
  signal \timer1_carry__6_i_1__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__6_i_2__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__6_i_3__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__6_n_2\ : STD_LOGIC;
  signal \timer1_carry__6_n_3\ : STD_LOGIC;
  signal \timer1_carry_i_1__0_n_0\ : STD_LOGIC;
  signal \timer1_carry_i_2__0_n_0\ : STD_LOGIC;
  signal \timer1_carry_i_3__0_n_0\ : STD_LOGIC;
  signal \timer1_carry_i_4__0_n_0\ : STD_LOGIC;
  signal timer1_carry_n_0 : STD_LOGIC;
  signal timer1_carry_n_1 : STD_LOGIC;
  signal timer1_carry_n_2 : STD_LOGIC;
  signal timer1_carry_n_3 : STD_LOGIC;
  signal \timer[0]_i_1_n_0\ : STD_LOGIC;
  signal \timer[0]_i_2_n_0\ : STD_LOGIC;
  signal \timer[14]_i_1_n_0\ : STD_LOGIC;
  signal \timer[16]_i_1_n_0\ : STD_LOGIC;
  signal \timer[17]_i_1_n_0\ : STD_LOGIC;
  signal \timer[18]_i_1_n_0\ : STD_LOGIC;
  signal \timer[19]_i_1_n_0\ : STD_LOGIC;
  signal \timer[19]_i_2_n_0\ : STD_LOGIC;
  signal \timer[31]_i_1__0_n_0\ : STD_LOGIC;
  signal \timer[6]_i_1__0_n_0\ : STD_LOGIC;
  signal \timer[9]_i_1__0_n_0\ : STD_LOGIC;
  signal \NLW_timer1_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_timer1_carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_state[1]_i_2__0\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \SCCB_interface_addr[7]_i_2\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of SCCB_interface_start_i_1 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \dout[0]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \dout[10]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \dout[11]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \dout[12]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \dout[13]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \dout[14]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \dout[15]_i_2\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \dout[1]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \dout[2]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \dout[3]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \dout[4]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \dout[5]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \dout[6]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \dout[7]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \dout[8]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \dout[9]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \rom_addr[0]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \rom_addr[1]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \rom_addr[2]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \rom_addr[3]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \rom_addr[4]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \rom_addr[7]_i_5\ : label is "soft_lutpair22";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of timer1_carry : label is 35;
  attribute ADDER_THRESHOLD of \timer1_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \timer1_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \timer1_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \timer1_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \timer1_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \timer1_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \timer1_carry__6\ : label is 35;
  attribute SOFT_HLUTNM of \timer[0]_i_2\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \timer[14]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \timer[16]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \timer[17]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \timer[18]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \timer[6]_i_1__0\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \timer[9]_i_1__0\ : label is "soft_lutpair19";
begin
  FSM_state(1 downto 0) <= \^fsm_state\(1 downto 0);
  SCCB_start <= \^sccb_start\;
  done <= \^done\;
\FSM_state[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8FA0"
    )
        port map (
      I0 => \^fsm_state\(0),
      I1 => \FSM_state[1]_i_2__0_n_0\,
      I2 => \FSM_state_reg[1]_0\,
      I3 => \^fsm_state\(1),
      O => \FSM_state[1]_i_1_n_0\
    );
\FSM_state[1]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => timer(7),
      I1 => timer(6),
      I2 => timer(9),
      I3 => timer(8),
      O => \FSM_state[1]_i_10_n_0\
    );
\FSM_state[1]_i_11\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => timer(15),
      I1 => timer(14),
      I2 => timer(17),
      I3 => timer(16),
      O => \FSM_state[1]_i_11_n_0\
    );
\FSM_state[1]_i_2__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \FSM_state[1]_i_4_n_0\,
      I1 => \FSM_state[1]_i_5_n_0\,
      I2 => \FSM_state[1]_i_6_n_0\,
      I3 => timer(0),
      O => \FSM_state[1]_i_2__0_n_0\
    );
\FSM_state[1]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \FSM_state[1]_i_7_n_0\,
      I1 => \FSM_state[1]_i_8_n_0\,
      I2 => timer(31),
      I3 => timer(30),
      I4 => timer(1),
      I5 => \FSM_state[1]_i_9_n_0\,
      O => \FSM_state[1]_i_4_n_0\
    );
\FSM_state[1]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => timer(4),
      I1 => timer(5),
      I2 => timer(2),
      I3 => timer(3),
      I4 => \FSM_state[1]_i_10_n_0\,
      O => \FSM_state[1]_i_5_n_0\
    );
\FSM_state[1]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => timer(12),
      I1 => timer(13),
      I2 => timer(10),
      I3 => timer(11),
      I4 => \FSM_state[1]_i_11_n_0\,
      O => \FSM_state[1]_i_6_n_0\
    );
\FSM_state[1]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => timer(23),
      I1 => timer(22),
      I2 => timer(25),
      I3 => timer(24),
      O => \FSM_state[1]_i_7_n_0\
    );
\FSM_state[1]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => timer(19),
      I1 => timer(18),
      I2 => timer(21),
      I3 => timer(20),
      O => \FSM_state[1]_i_8_n_0\
    );
\FSM_state[1]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => timer(27),
      I1 => timer(26),
      I2 => timer(29),
      I3 => timer(28),
      O => \FSM_state[1]_i_9_n_0\
    );
\FSM_state_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \FSM_state_reg[0]_1\,
      Q => \^fsm_state\(0),
      R => '0'
    );
\FSM_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \FSM_state[1]_i_1_n_0\,
      Q => \^fsm_state\(1),
      R => '0'
    );
\SCCB_interface_addr[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \^fsm_state\(0),
      I1 => SCCB_ready,
      I2 => \^fsm_state\(1),
      O => \FSM_state_reg[0]_0\
    );
\SCCB_interface_addr_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => E(0),
      D => rom_dout(8),
      Q => Q(0),
      R => '0'
    );
\SCCB_interface_addr_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => E(0),
      D => rom_dout(9),
      Q => Q(1),
      R => '0'
    );
\SCCB_interface_addr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => E(0),
      D => rom_dout(10),
      Q => Q(2),
      R => '0'
    );
\SCCB_interface_addr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => E(0),
      D => rom_dout(11),
      Q => Q(3),
      R => '0'
    );
\SCCB_interface_addr_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => E(0),
      D => rom_dout(12),
      Q => Q(4),
      R => '0'
    );
\SCCB_interface_addr_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => E(0),
      D => rom_dout(13),
      Q => Q(5),
      R => '0'
    );
\SCCB_interface_addr_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => E(0),
      D => rom_dout(14),
      Q => Q(6),
      R => '0'
    );
\SCCB_interface_addr_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => E(0),
      D => rom_dout(15),
      Q => Q(7),
      R => '0'
    );
\SCCB_interface_data_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => E(0),
      D => rom_dout(0),
      Q => \SCCB_interface_data_reg[7]_0\(0),
      R => '0'
    );
\SCCB_interface_data_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => E(0),
      D => rom_dout(1),
      Q => \SCCB_interface_data_reg[7]_0\(1),
      R => '0'
    );
\SCCB_interface_data_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => E(0),
      D => rom_dout(2),
      Q => \SCCB_interface_data_reg[7]_0\(2),
      R => '0'
    );
\SCCB_interface_data_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => E(0),
      D => rom_dout(3),
      Q => \SCCB_interface_data_reg[7]_0\(3),
      R => '0'
    );
\SCCB_interface_data_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => E(0),
      D => rom_dout(4),
      Q => \SCCB_interface_data_reg[7]_0\(4),
      R => '0'
    );
\SCCB_interface_data_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => E(0),
      D => rom_dout(5),
      Q => \SCCB_interface_data_reg[7]_0\(5),
      R => '0'
    );
\SCCB_interface_data_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => E(0),
      D => rom_dout(6),
      Q => \SCCB_interface_data_reg[7]_0\(6),
      R => '0'
    );
\SCCB_interface_data_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => E(0),
      D => rom_dout(7),
      Q => \SCCB_interface_data_reg[7]_0\(7),
      R => '0'
    );
SCCB_interface_start_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"70777000"
    )
        port map (
      I0 => \^fsm_state\(0),
      I1 => \^fsm_state\(1),
      I2 => SCCB_ready,
      I3 => E(0),
      I4 => \^sccb_start\,
      O => SCCB_interface_start_i_1_n_0
    );
SCCB_interface_start_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => SCCB_interface_start_i_1_n_0,
      Q => \^sccb_start\,
      R => '0'
    );
done_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE0C"
    )
        port map (
      I0 => reset,
      I1 => \^fsm_state\(1),
      I2 => \^fsm_state\(0),
      I3 => \^done\,
      O => done_i_1_n_0
    );
done_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => done_i_1_n_0,
      Q => \^done\,
      R => '0'
    );
\dout[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2FC0"
    )
        port map (
      I0 => rom_addr(2),
      I1 => rom_addr(3),
      I2 => rom_addr(0),
      I3 => rom_addr(1),
      O => \rom_addr_reg[2]_0\
    );
\dout[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9830"
    )
        port map (
      I0 => rom_addr(3),
      I1 => rom_addr(0),
      I2 => rom_addr(2),
      I3 => rom_addr(1),
      O => \rom_addr_reg[3]_6\
    );
\dout[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B684"
    )
        port map (
      I0 => rom_addr(1),
      I1 => rom_addr(2),
      I2 => rom_addr(0),
      I3 => rom_addr(3),
      O => \rom_addr_reg[1]_0\
    );
\dout[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FA3F"
    )
        port map (
      I0 => rom_addr(3),
      I1 => rom_addr(0),
      I2 => rom_addr(1),
      I3 => rom_addr(2),
      O => \rom_addr_reg[3]_4\
    );
\dout[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(3),
      I2 => rom_addr(1),
      O => \rom_addr_reg[0]_2\
    );
\dout[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0220"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(3),
      I2 => rom_addr(1),
      I3 => rom_addr(2),
      O => \rom_addr_reg[0]_3\
    );
\dout[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => rom_addr(5),
      I1 => rom_addr(4),
      I2 => rom_addr(7),
      I3 => rom_addr(6),
      O => \rom_addr_reg[5]_0\
    );
\dout[15]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0100"
    )
        port map (
      I0 => rom_addr(3),
      I1 => rom_addr(0),
      I2 => rom_addr(1),
      I3 => rom_addr(2),
      O => \rom_addr_reg[3]_7\
    );
\dout[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"30C2"
    )
        port map (
      I0 => rom_addr(2),
      I1 => rom_addr(1),
      I2 => rom_addr(3),
      I3 => rom_addr(0),
      O => \rom_addr_reg[2]_1\
    );
\dout[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0086"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(3),
      I2 => rom_addr(2),
      I3 => rom_addr(1),
      O => \rom_addr_reg[0]_1\
    );
\dout[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0420"
    )
        port map (
      I0 => rom_addr(2),
      I1 => rom_addr(1),
      I2 => rom_addr(0),
      I3 => rom_addr(3),
      O => \rom_addr_reg[2]_2\
    );
\dout[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1064"
    )
        port map (
      I0 => rom_addr(3),
      I1 => rom_addr(0),
      I2 => rom_addr(1),
      I3 => rom_addr(2),
      O => \rom_addr_reg[3]_1\
    );
\dout[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E00A"
    )
        port map (
      I0 => rom_addr(3),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      I3 => rom_addr(0),
      O => \rom_addr_reg[3]_2\
    );
\dout[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2680"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(3),
      I2 => rom_addr(2),
      I3 => rom_addr(1),
      O => \rom_addr_reg[0]_0\
    );
\dout[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0843"
    )
        port map (
      I0 => rom_addr(3),
      I1 => rom_addr(0),
      I2 => rom_addr(1),
      I3 => rom_addr(2),
      O => \rom_addr_reg[3]_5\
    );
\dout[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3818"
    )
        port map (
      I0 => rom_addr(3),
      I1 => rom_addr(0),
      I2 => rom_addr(1),
      I3 => rom_addr(2),
      O => \rom_addr_reg[3]_3\
    );
\dout[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9E27"
    )
        port map (
      I0 => rom_addr(3),
      I1 => rom_addr(0),
      I2 => rom_addr(1),
      I3 => rom_addr(2),
      O => \rom_addr_reg[3]_0\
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
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      O => p_0_in(1)
    );
\rom_addr[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(1),
      I2 => rom_addr(2),
      O => p_0_in(2)
    );
\rom_addr[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6CCC"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(3),
      I2 => rom_addr(1),
      I3 => rom_addr(2),
      O => p_0_in(3)
    );
\rom_addr[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => rom_addr(1),
      I1 => rom_addr(2),
      I2 => rom_addr(0),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      O => p_0_in(4)
    );
\rom_addr[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => rom_addr(4),
      I1 => rom_addr(3),
      I2 => rom_addr(0),
      I3 => rom_addr(2),
      I4 => rom_addr(1),
      I5 => rom_addr(5),
      O => p_0_in(5)
    );
\rom_addr[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"DFFFFFFF20000000"
    )
        port map (
      I0 => rom_addr(5),
      I1 => \rom_addr[7]_i_6_n_0\,
      I2 => rom_addr(0),
      I3 => rom_addr(3),
      I4 => rom_addr(4),
      I5 => rom_addr(6),
      O => p_0_in(6)
    );
\rom_addr[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^fsm_state\(0),
      I1 => \^fsm_state\(1),
      O => \rom_addr[7]_i_1_n_0\
    );
\rom_addr[7]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF002000"
    )
        port map (
      I0 => SCCB_ready,
      I1 => \^fsm_state\(1),
      I2 => \timer_reg[31]_0\,
      I3 => \^fsm_state\(0),
      I4 => \rom_addr_reg[0]_4\,
      O => \rom_addr[7]_i_2_n_0\
    );
\rom_addr[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFF7FFFF00080000"
    )
        port map (
      I0 => rom_addr(6),
      I1 => rom_addr(4),
      I2 => \rom_addr[7]_i_5_n_0\,
      I3 => \rom_addr[7]_i_6_n_0\,
      I4 => rom_addr(5),
      I5 => rom_addr(7),
      O => p_0_in(7)
    );
\rom_addr[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => rom_addr(0),
      I1 => rom_addr(3),
      O => \rom_addr[7]_i_5_n_0\
    );
\rom_addr[7]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => rom_addr(1),
      I1 => rom_addr(2),
      O => \rom_addr[7]_i_6_n_0\
    );
\rom_addr_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \rom_addr[7]_i_2_n_0\,
      D => \rom_addr[0]_i_1_n_0\,
      Q => rom_addr(0),
      R => \rom_addr[7]_i_1_n_0\
    );
\rom_addr_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \rom_addr[7]_i_2_n_0\,
      D => p_0_in(1),
      Q => rom_addr(1),
      R => \rom_addr[7]_i_1_n_0\
    );
\rom_addr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \rom_addr[7]_i_2_n_0\,
      D => p_0_in(2),
      Q => rom_addr(2),
      R => \rom_addr[7]_i_1_n_0\
    );
\rom_addr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \rom_addr[7]_i_2_n_0\,
      D => p_0_in(3),
      Q => rom_addr(3),
      R => \rom_addr[7]_i_1_n_0\
    );
\rom_addr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \rom_addr[7]_i_2_n_0\,
      D => p_0_in(4),
      Q => rom_addr(4),
      R => \rom_addr[7]_i_1_n_0\
    );
\rom_addr_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \rom_addr[7]_i_2_n_0\,
      D => p_0_in(5),
      Q => rom_addr(5),
      R => \rom_addr[7]_i_1_n_0\
    );
\rom_addr_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \rom_addr[7]_i_2_n_0\,
      D => p_0_in(6),
      Q => rom_addr(6),
      R => \rom_addr[7]_i_1_n_0\
    );
\rom_addr_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \rom_addr[7]_i_2_n_0\,
      D => p_0_in(7),
      Q => rom_addr(7),
      R => \rom_addr[7]_i_1_n_0\
    );
timer1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => timer1_carry_n_0,
      CO(2) => timer1_carry_n_1,
      CO(1) => timer1_carry_n_2,
      CO(0) => timer1_carry_n_3,
      CYINIT => timer(0),
      DI(3 downto 0) => timer(4 downto 1),
      O(3 downto 0) => data0(4 downto 1),
      S(3) => \timer1_carry_i_1__0_n_0\,
      S(2) => \timer1_carry_i_2__0_n_0\,
      S(1) => \timer1_carry_i_3__0_n_0\,
      S(0) => \timer1_carry_i_4__0_n_0\
    );
\timer1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => timer1_carry_n_0,
      CO(3) => \timer1_carry__0_n_0\,
      CO(2) => \timer1_carry__0_n_1\,
      CO(1) => \timer1_carry__0_n_2\,
      CO(0) => \timer1_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => timer(8 downto 5),
      O(3 downto 0) => data0(8 downto 5),
      S(3) => \timer1_carry__0_i_1__0_n_0\,
      S(2) => \timer1_carry__0_i_2__0_n_0\,
      S(1) => \timer1_carry__0_i_3__0_n_0\,
      S(0) => \timer1_carry__0_i_4__0_n_0\
    );
\timer1_carry__0_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(8),
      O => \timer1_carry__0_i_1__0_n_0\
    );
\timer1_carry__0_i_2__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(7),
      O => \timer1_carry__0_i_2__0_n_0\
    );
\timer1_carry__0_i_3__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(6),
      O => \timer1_carry__0_i_3__0_n_0\
    );
\timer1_carry__0_i_4__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(5),
      O => \timer1_carry__0_i_4__0_n_0\
    );
\timer1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer1_carry__0_n_0\,
      CO(3) => \timer1_carry__1_n_0\,
      CO(2) => \timer1_carry__1_n_1\,
      CO(1) => \timer1_carry__1_n_2\,
      CO(0) => \timer1_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => timer(12 downto 9),
      O(3 downto 0) => data0(12 downto 9),
      S(3) => \timer1_carry__1_i_1__0_n_0\,
      S(2) => \timer1_carry__1_i_2__0_n_0\,
      S(1) => \timer1_carry__1_i_3__0_n_0\,
      S(0) => \timer1_carry__1_i_4__0_n_0\
    );
\timer1_carry__1_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(12),
      O => \timer1_carry__1_i_1__0_n_0\
    );
\timer1_carry__1_i_2__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(11),
      O => \timer1_carry__1_i_2__0_n_0\
    );
\timer1_carry__1_i_3__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(10),
      O => \timer1_carry__1_i_3__0_n_0\
    );
\timer1_carry__1_i_4__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(9),
      O => \timer1_carry__1_i_4__0_n_0\
    );
\timer1_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer1_carry__1_n_0\,
      CO(3) => \timer1_carry__2_n_0\,
      CO(2) => \timer1_carry__2_n_1\,
      CO(1) => \timer1_carry__2_n_2\,
      CO(0) => \timer1_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => timer(16 downto 13),
      O(3 downto 0) => data0(16 downto 13),
      S(3) => \timer1_carry__2_i_1__0_n_0\,
      S(2) => \timer1_carry__2_i_2__0_n_0\,
      S(1) => \timer1_carry__2_i_3__0_n_0\,
      S(0) => \timer1_carry__2_i_4__0_n_0\
    );
\timer1_carry__2_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(16),
      O => \timer1_carry__2_i_1__0_n_0\
    );
\timer1_carry__2_i_2__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(15),
      O => \timer1_carry__2_i_2__0_n_0\
    );
\timer1_carry__2_i_3__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(14),
      O => \timer1_carry__2_i_3__0_n_0\
    );
\timer1_carry__2_i_4__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(13),
      O => \timer1_carry__2_i_4__0_n_0\
    );
\timer1_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer1_carry__2_n_0\,
      CO(3) => \timer1_carry__3_n_0\,
      CO(2) => \timer1_carry__3_n_1\,
      CO(1) => \timer1_carry__3_n_2\,
      CO(0) => \timer1_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => timer(20 downto 17),
      O(3 downto 0) => data0(20 downto 17),
      S(3) => \timer1_carry__3_i_1__0_n_0\,
      S(2) => \timer1_carry__3_i_2__0_n_0\,
      S(1) => \timer1_carry__3_i_3__0_n_0\,
      S(0) => \timer1_carry__3_i_4__0_n_0\
    );
\timer1_carry__3_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(20),
      O => \timer1_carry__3_i_1__0_n_0\
    );
\timer1_carry__3_i_2__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(19),
      O => \timer1_carry__3_i_2__0_n_0\
    );
\timer1_carry__3_i_3__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(18),
      O => \timer1_carry__3_i_3__0_n_0\
    );
\timer1_carry__3_i_4__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(17),
      O => \timer1_carry__3_i_4__0_n_0\
    );
\timer1_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer1_carry__3_n_0\,
      CO(3) => \timer1_carry__4_n_0\,
      CO(2) => \timer1_carry__4_n_1\,
      CO(1) => \timer1_carry__4_n_2\,
      CO(0) => \timer1_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => timer(24 downto 21),
      O(3 downto 0) => data0(24 downto 21),
      S(3) => \timer1_carry__4_i_1__0_n_0\,
      S(2) => \timer1_carry__4_i_2__0_n_0\,
      S(1) => \timer1_carry__4_i_3__0_n_0\,
      S(0) => \timer1_carry__4_i_4__0_n_0\
    );
\timer1_carry__4_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(24),
      O => \timer1_carry__4_i_1__0_n_0\
    );
\timer1_carry__4_i_2__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(23),
      O => \timer1_carry__4_i_2__0_n_0\
    );
\timer1_carry__4_i_3__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(22),
      O => \timer1_carry__4_i_3__0_n_0\
    );
\timer1_carry__4_i_4__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(21),
      O => \timer1_carry__4_i_4__0_n_0\
    );
\timer1_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer1_carry__4_n_0\,
      CO(3) => \timer1_carry__5_n_0\,
      CO(2) => \timer1_carry__5_n_1\,
      CO(1) => \timer1_carry__5_n_2\,
      CO(0) => \timer1_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => timer(28 downto 25),
      O(3 downto 0) => data0(28 downto 25),
      S(3) => \timer1_carry__5_i_1__0_n_0\,
      S(2) => \timer1_carry__5_i_2__0_n_0\,
      S(1) => \timer1_carry__5_i_3__0_n_0\,
      S(0) => \timer1_carry__5_i_4__0_n_0\
    );
\timer1_carry__5_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(28),
      O => \timer1_carry__5_i_1__0_n_0\
    );
\timer1_carry__5_i_2__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(27),
      O => \timer1_carry__5_i_2__0_n_0\
    );
\timer1_carry__5_i_3__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(26),
      O => \timer1_carry__5_i_3__0_n_0\
    );
\timer1_carry__5_i_4__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(25),
      O => \timer1_carry__5_i_4__0_n_0\
    );
\timer1_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer1_carry__5_n_0\,
      CO(3 downto 2) => \NLW_timer1_carry__6_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \timer1_carry__6_n_2\,
      CO(0) => \timer1_carry__6_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => timer(30 downto 29),
      O(3) => \NLW_timer1_carry__6_O_UNCONNECTED\(3),
      O(2 downto 0) => data0(31 downto 29),
      S(3) => '0',
      S(2) => \timer1_carry__6_i_1__0_n_0\,
      S(1) => \timer1_carry__6_i_2__0_n_0\,
      S(0) => \timer1_carry__6_i_3__0_n_0\
    );
\timer1_carry__6_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(31),
      O => \timer1_carry__6_i_1__0_n_0\
    );
\timer1_carry__6_i_2__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(30),
      O => \timer1_carry__6_i_2__0_n_0\
    );
\timer1_carry__6_i_3__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(29),
      O => \timer1_carry__6_i_3__0_n_0\
    );
\timer1_carry_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(4),
      O => \timer1_carry_i_1__0_n_0\
    );
\timer1_carry_i_2__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(3),
      O => \timer1_carry_i_2__0_n_0\
    );
\timer1_carry_i_3__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(2),
      O => \timer1_carry_i_3__0_n_0\
    );
\timer1_carry_i_4__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(1),
      O => \timer1_carry_i_4__0_n_0\
    );
\timer[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000F0F0F88808080"
    )
        port map (
      I0 => \^fsm_state\(1),
      I1 => \timer[0]_i_2_n_0\,
      I2 => \timer_reg[0]_1\,
      I3 => \^fsm_state\(0),
      I4 => \timer_reg[0]_0\,
      I5 => timer(0),
      O => \timer[0]_i_1_n_0\
    );
\timer[0]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \FSM_state[1]_i_6_n_0\,
      I1 => \FSM_state[1]_i_5_n_0\,
      I2 => \FSM_state[1]_i_4_n_0\,
      O => \timer[0]_i_2_n_0\
    );
\timer[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \^fsm_state\(1),
      I1 => \FSM_state[1]_i_2__0_n_0\,
      I2 => data0(14),
      O => \timer[14]_i_1_n_0\
    );
\timer[16]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \^fsm_state\(1),
      I1 => \FSM_state[1]_i_2__0_n_0\,
      I2 => data0(16),
      O => \timer[16]_i_1_n_0\
    );
\timer[17]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \^fsm_state\(1),
      I1 => \FSM_state[1]_i_2__0_n_0\,
      I2 => data0(17),
      O => \timer[17]_i_1_n_0\
    );
\timer[18]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \^fsm_state\(1),
      I1 => \FSM_state[1]_i_2__0_n_0\,
      I2 => data0(18),
      O => \timer[18]_i_1_n_0\
    );
\timer[19]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \^fsm_state\(1),
      I1 => \timer_reg[6]_0\,
      I2 => \timer_reg[6]_1\,
      I3 => \^fsm_state\(0),
      O => \timer[19]_i_1_n_0\
    );
\timer[19]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \^fsm_state\(1),
      I1 => \FSM_state[1]_i_2__0_n_0\,
      I2 => data0(19),
      O => \timer[19]_i_2_n_0\
    );
\timer[31]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000C888C888C888"
    )
        port map (
      I0 => \timer_reg[0]_0\,
      I1 => \^fsm_state\(0),
      I2 => \timer_reg[31]_0\,
      I3 => SCCB_ready,
      I4 => \^fsm_state\(1),
      I5 => \FSM_state[1]_i_2__0_n_0\,
      O => \timer[31]_i_1__0_n_0\
    );
\timer[6]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \^fsm_state\(1),
      I1 => \FSM_state[1]_i_2__0_n_0\,
      I2 => data0(6),
      O => \timer[6]_i_1__0_n_0\
    );
\timer[9]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \^fsm_state\(1),
      I1 => \FSM_state[1]_i_2__0_n_0\,
      I2 => data0(9),
      O => \timer[9]_i_1__0_n_0\
    );
\timer_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \timer[0]_i_1_n_0\,
      Q => timer(0),
      R => '0'
    );
\timer_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(10),
      Q => timer(10),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(11),
      Q => timer(11),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(12),
      Q => timer(12),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(13),
      Q => timer(13),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[14]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => \timer[14]_i_1_n_0\,
      Q => timer(14),
      S => \timer[19]_i_1_n_0\
    );
\timer_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(15),
      Q => timer(15),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[16]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => \timer[16]_i_1_n_0\,
      Q => timer(16),
      S => \timer[19]_i_1_n_0\
    );
\timer_reg[17]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => \timer[17]_i_1_n_0\,
      Q => timer(17),
      S => \timer[19]_i_1_n_0\
    );
\timer_reg[18]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => \timer[18]_i_1_n_0\,
      Q => timer(18),
      S => \timer[19]_i_1_n_0\
    );
\timer_reg[19]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => \timer[19]_i_2_n_0\,
      Q => timer(19),
      S => \timer[19]_i_1_n_0\
    );
\timer_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(1),
      Q => timer(1),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(20),
      Q => timer(20),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(21),
      Q => timer(21),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(22),
      Q => timer(22),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(23),
      Q => timer(23),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(24),
      Q => timer(24),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(25),
      Q => timer(25),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(26),
      Q => timer(26),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(27),
      Q => timer(27),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(28),
      Q => timer(28),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(29),
      Q => timer(29),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(2),
      Q => timer(2),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(30),
      Q => timer(30),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(31),
      Q => timer(31),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(3),
      Q => timer(3),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(4),
      Q => timer(4),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(5),
      Q => timer(5),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[6]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => \timer[6]_i_1__0_n_0\,
      Q => timer(6),
      S => \timer[19]_i_1_n_0\
    );
\timer_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(7),
      Q => timer(7),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => data0(8),
      Q => timer(8),
      R => \timer[31]_i_1__0_n_0\
    );
\timer_reg[9]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer_reg[31]_1\,
      D => \timer[9]_i_1__0_n_0\,
      Q => timer(9),
      S => \timer[19]_i_1_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ov7670_top_camera_configure_0_0_OV7670_config_rom is
  port (
    reset_0 : out STD_LOGIC;
    \dout_reg[9]_0\ : out STD_LOGIC;
    ready_reg : out STD_LOGIC;
    ready_reg_0 : out STD_LOGIC;
    \dout_reg[1]_0\ : out STD_LOGIC;
    \dout_reg[0]_0\ : out STD_LOGIC;
    \FSM_state_reg[0]\ : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    rom_dout : out STD_LOGIC_VECTOR ( 15 downto 0 );
    \dout_reg[0]_1\ : out STD_LOGIC;
    \dout_reg[1]_1\ : out STD_LOGIC;
    reset : in STD_LOGIC;
    FSM_state : in STD_LOGIC_VECTOR ( 1 downto 0 );
    SCCB_ready : in STD_LOGIC;
    \SCCB_interface_data_reg[0]\ : in STD_LOGIC;
    \dout_reg[15]_0\ : in STD_LOGIC;
    \dout_reg[15]_1\ : in STD_LOGIC;
    clk : in STD_LOGIC;
    \dout_reg[14]_0\ : in STD_LOGIC;
    \dout_reg[13]_0\ : in STD_LOGIC;
    \dout_reg[12]_0\ : in STD_LOGIC;
    \dout_reg[11]_0\ : in STD_LOGIC;
    \dout_reg[10]_0\ : in STD_LOGIC;
    \dout_reg[9]_1\ : in STD_LOGIC;
    \dout_reg[8]_0\ : in STD_LOGIC;
    \dout_reg[7]_0\ : in STD_LOGIC;
    \dout_reg[6]_0\ : in STD_LOGIC;
    \dout_reg[5]_0\ : in STD_LOGIC;
    \dout_reg[4]_0\ : in STD_LOGIC;
    \dout_reg[3]_0\ : in STD_LOGIC;
    \dout_reg[2]_0\ : in STD_LOGIC;
    \dout_reg[1]_2\ : in STD_LOGIC;
    \dout_reg[0]_2\ : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of ov7670_top_camera_configure_0_0_OV7670_config_rom : entity is "OV7670_config_rom";
end ov7670_top_camera_configure_0_0_OV7670_config_rom;

architecture STRUCTURE of ov7670_top_camera_configure_0_0_OV7670_config_rom is
  signal \FSM_state[0]_i_2__0_n_0\ : STD_LOGIC;
  signal \FSM_state[0]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_state[0]_i_5_n_0\ : STD_LOGIC;
  signal \^dout_reg[0]_0\ : STD_LOGIC;
  signal \^dout_reg[0]_1\ : STD_LOGIC;
  signal \^dout_reg[1]_0\ : STD_LOGIC;
  signal \^dout_reg[9]_0\ : STD_LOGIC;
  signal \^ready_reg\ : STD_LOGIC;
  signal \^rom_dout\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_state[0]_i_2__0\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \timer[31]_i_4\ : label is "soft_lutpair23";
begin
  \dout_reg[0]_0\ <= \^dout_reg[0]_0\;
  \dout_reg[0]_1\ <= \^dout_reg[0]_1\;
  \dout_reg[1]_0\ <= \^dout_reg[1]_0\;
  \dout_reg[9]_0\ <= \^dout_reg[9]_0\;
  ready_reg <= \^ready_reg\;
  rom_dout(15 downto 0) <= \^rom_dout\(15 downto 0);
\FSM_state[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFCFFFF00550000"
    )
        port map (
      I0 => reset,
      I1 => \FSM_state[0]_i_2__0_n_0\,
      I2 => \^dout_reg[9]_0\,
      I3 => FSM_state(1),
      I4 => \^ready_reg\,
      I5 => FSM_state(0),
      O => reset_0
    );
\FSM_state[0]_i_2__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \^rom_dout\(0),
      I1 => \^rom_dout\(2),
      I2 => \^rom_dout\(3),
      I3 => \^rom_dout\(1),
      O => \FSM_state[0]_i_2__0_n_0\
    );
\FSM_state[0]_i_3__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFBFFFFFFF"
    )
        port map (
      I0 => \FSM_state[0]_i_4_n_0\,
      I1 => \^rom_dout\(9),
      I2 => \^rom_dout\(8),
      I3 => \^rom_dout\(11),
      I4 => \^rom_dout\(10),
      I5 => \FSM_state[0]_i_5_n_0\,
      O => \^dout_reg[9]_0\
    );
\FSM_state[0]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \^rom_dout\(13),
      I1 => \^rom_dout\(12),
      I2 => \^rom_dout\(15),
      I3 => \^rom_dout\(14),
      O => \FSM_state[0]_i_4_n_0\
    );
\FSM_state[0]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \^rom_dout\(5),
      I1 => \^rom_dout\(4),
      I2 => \^rom_dout\(7),
      I3 => \^rom_dout\(6),
      O => \FSM_state[0]_i_5_n_0\
    );
\FSM_state[1]_i_3__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFCFFFCFDF"
    )
        port map (
      I0 => \FSM_state[0]_i_2__0_n_0\,
      I1 => SCCB_ready,
      I2 => FSM_state(0),
      I3 => \^dout_reg[9]_0\,
      I4 => \^dout_reg[0]_1\,
      I5 => FSM_state(1),
      O => \^ready_reg\
    );
\SCCB_interface_addr[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8CCCCCCCCCCCCCC8"
    )
        port map (
      I0 => \^dout_reg[9]_0\,
      I1 => \SCCB_interface_data_reg[0]\,
      I2 => \^rom_dout\(0),
      I3 => \^rom_dout\(2),
      I4 => \^rom_dout\(3),
      I5 => \^rom_dout\(1),
      O => E(0)
    );
\dout_reg[0]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => \dout_reg[0]_2\,
      Q => \^rom_dout\(0),
      S => \dout_reg[15]_0\
    );
\dout_reg[10]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => \dout_reg[10]_0\,
      Q => \^rom_dout\(10),
      S => \dout_reg[15]_0\
    );
\dout_reg[11]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => \dout_reg[11]_0\,
      Q => \^rom_dout\(11),
      S => \dout_reg[15]_0\
    );
\dout_reg[12]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => \dout_reg[12]_0\,
      Q => \^rom_dout\(12),
      S => \dout_reg[15]_0\
    );
\dout_reg[13]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => \dout_reg[13]_0\,
      Q => \^rom_dout\(13),
      S => \dout_reg[15]_0\
    );
\dout_reg[14]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => \dout_reg[14]_0\,
      Q => \^rom_dout\(14),
      S => \dout_reg[15]_0\
    );
\dout_reg[15]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => \dout_reg[15]_1\,
      Q => \^rom_dout\(15),
      S => \dout_reg[15]_0\
    );
\dout_reg[1]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => \dout_reg[1]_2\,
      Q => \^rom_dout\(1),
      S => \dout_reg[15]_0\
    );
\dout_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => \dout_reg[2]_0\,
      Q => \^rom_dout\(2),
      S => \dout_reg[15]_0\
    );
\dout_reg[3]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => \dout_reg[3]_0\,
      Q => \^rom_dout\(3),
      S => \dout_reg[15]_0\
    );
\dout_reg[4]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => \dout_reg[4]_0\,
      Q => \^rom_dout\(4),
      S => \dout_reg[15]_0\
    );
\dout_reg[5]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => \dout_reg[5]_0\,
      Q => \^rom_dout\(5),
      S => \dout_reg[15]_0\
    );
\dout_reg[6]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => \dout_reg[6]_0\,
      Q => \^rom_dout\(6),
      S => \dout_reg[15]_0\
    );
\dout_reg[7]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => \dout_reg[7]_0\,
      Q => \^rom_dout\(7),
      S => \dout_reg[15]_0\
    );
\dout_reg[8]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => \dout_reg[8]_0\,
      Q => \^rom_dout\(8),
      S => \dout_reg[15]_0\
    );
\dout_reg[9]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => \dout_reg[9]_1\,
      Q => \^rom_dout\(9),
      S => \dout_reg[15]_0\
    );
\rom_addr[7]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => \^rom_dout\(1),
      I1 => \^rom_dout\(3),
      I2 => \^rom_dout\(2),
      I3 => \^rom_dout\(0),
      I4 => FSM_state(1),
      I5 => \^dout_reg[9]_0\,
      O => \dout_reg[1]_1\
    );
\timer[0]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E000"
    )
        port map (
      I0 => \^dout_reg[9]_0\,
      I1 => \FSM_state[0]_i_2__0_n_0\,
      I2 => FSM_state(0),
      I3 => SCCB_ready,
      O => \FSM_state_reg[0]\
    );
\timer[19]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => \^rom_dout\(0),
      I1 => \^rom_dout\(2),
      I2 => \^rom_dout\(3),
      I3 => \^rom_dout\(1),
      O => \^dout_reg[0]_1\
    );
\timer[31]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F080"
    )
        port map (
      I0 => SCCB_ready,
      I1 => \^dout_reg[1]_0\,
      I2 => FSM_state(0),
      I3 => \^dout_reg[0]_0\,
      O => ready_reg_0
    );
\timer[31]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF00000001"
    )
        port map (
      I0 => \^dout_reg[9]_0\,
      I1 => \^rom_dout\(0),
      I2 => \^rom_dout\(2),
      I3 => \^rom_dout\(3),
      I4 => \^rom_dout\(1),
      I5 => FSM_state(1),
      O => \^dout_reg[0]_0\
    );
\timer[31]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => \^rom_dout\(1),
      I1 => \^rom_dout\(3),
      I2 => \^rom_dout\(2),
      I3 => \^rom_dout\(0),
      I4 => \^dout_reg[9]_0\,
      O => \^dout_reg[1]_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ov7670_top_camera_configure_0_0_SCCB_interface is
  port (
    sioc : out STD_LOGIC;
    siod : out STD_LOGIC;
    SCCB_ready : out STD_LOGIC;
    clk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 7 downto 0 );
    \latched_address_reg[7]_0\ : in STD_LOGIC_VECTOR ( 7 downto 0 );
    SCCB_start : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of ov7670_top_camera_configure_0_0_SCCB_interface : entity is "SCCB_interface";
end ov7670_top_camera_configure_0_0_SCCB_interface;

architecture STRUCTURE of ov7670_top_camera_configure_0_0_SCCB_interface is
  signal FSM_return_state : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \FSM_return_state[3]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_return_state_reg_n_0_[0]\ : STD_LOGIC;
  signal \FSM_return_state_reg_n_0_[1]\ : STD_LOGIC;
  signal \FSM_return_state_reg_n_0_[2]\ : STD_LOGIC;
  signal \FSM_return_state_reg_n_0_[3]\ : STD_LOGIC;
  signal FSM_state : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \FSM_state[0]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_state[0]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_state[1]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_state[1]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_state[2]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_state[3]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_state[3]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_state[3]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_state[3]_i_5_n_0\ : STD_LOGIC;
  signal \FSM_state[3]_i_6_n_0\ : STD_LOGIC;
  signal \FSM_state[3]_i_7_n_0\ : STD_LOGIC;
  signal \FSM_state[3]_i_8_n_0\ : STD_LOGIC;
  signal \FSM_state[3]_i_9_n_0\ : STD_LOGIC;
  signal \FSM_state_reg_n_0_[0]\ : STD_LOGIC;
  signal \FSM_state_reg_n_0_[1]\ : STD_LOGIC;
  signal \FSM_state_reg_n_0_[2]\ : STD_LOGIC;
  signal \FSM_state_reg_n_0_[3]\ : STD_LOGIC;
  signal SCCB_SIOC_oe : STD_LOGIC;
  signal SCCB_SIOD_oe : STD_LOGIC;
  signal \^sccb_ready\ : STD_LOGIC;
  signal SIOC_oe_i_1_n_0 : STD_LOGIC;
  signal SIOD_oe_i_1_n_0 : STD_LOGIC;
  signal SIOD_oe_i_2_n_0 : STD_LOGIC;
  signal byte_counter : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \byte_counter[0]_i_1_n_0\ : STD_LOGIC;
  signal \byte_counter[1]_i_1_n_0\ : STD_LOGIC;
  signal byte_index : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \byte_index[0]_i_1_n_0\ : STD_LOGIC;
  signal \byte_index[1]_i_1_n_0\ : STD_LOGIC;
  signal \byte_index[2]_i_1_n_0\ : STD_LOGIC;
  signal \byte_index[3]_i_1_n_0\ : STD_LOGIC;
  signal \byte_index[3]_i_2_n_0\ : STD_LOGIC;
  signal data0 : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal latched_address : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal latched_data : STD_LOGIC;
  signal \latched_data_reg_n_0_[0]\ : STD_LOGIC;
  signal \latched_data_reg_n_0_[1]\ : STD_LOGIC;
  signal \latched_data_reg_n_0_[2]\ : STD_LOGIC;
  signal \latched_data_reg_n_0_[3]\ : STD_LOGIC;
  signal \latched_data_reg_n_0_[4]\ : STD_LOGIC;
  signal \latched_data_reg_n_0_[5]\ : STD_LOGIC;
  signal \latched_data_reg_n_0_[6]\ : STD_LOGIC;
  signal \latched_data_reg_n_0_[7]\ : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 10 downto 1 );
  signal ready_i_1_n_0 : STD_LOGIC;
  signal timer : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \timer1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \timer1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \timer1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \timer1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \timer1_carry__0_n_0\ : STD_LOGIC;
  signal \timer1_carry__0_n_1\ : STD_LOGIC;
  signal \timer1_carry__0_n_2\ : STD_LOGIC;
  signal \timer1_carry__0_n_3\ : STD_LOGIC;
  signal \timer1_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \timer1_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \timer1_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \timer1_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \timer1_carry__1_n_0\ : STD_LOGIC;
  signal \timer1_carry__1_n_1\ : STD_LOGIC;
  signal \timer1_carry__1_n_2\ : STD_LOGIC;
  signal \timer1_carry__1_n_3\ : STD_LOGIC;
  signal \timer1_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \timer1_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \timer1_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \timer1_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \timer1_carry__2_n_0\ : STD_LOGIC;
  signal \timer1_carry__2_n_1\ : STD_LOGIC;
  signal \timer1_carry__2_n_2\ : STD_LOGIC;
  signal \timer1_carry__2_n_3\ : STD_LOGIC;
  signal \timer1_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \timer1_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \timer1_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \timer1_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \timer1_carry__3_n_0\ : STD_LOGIC;
  signal \timer1_carry__3_n_1\ : STD_LOGIC;
  signal \timer1_carry__3_n_2\ : STD_LOGIC;
  signal \timer1_carry__3_n_3\ : STD_LOGIC;
  signal \timer1_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \timer1_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \timer1_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \timer1_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \timer1_carry__4_n_0\ : STD_LOGIC;
  signal \timer1_carry__4_n_1\ : STD_LOGIC;
  signal \timer1_carry__4_n_2\ : STD_LOGIC;
  signal \timer1_carry__4_n_3\ : STD_LOGIC;
  signal \timer1_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \timer1_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \timer1_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \timer1_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \timer1_carry__5_n_0\ : STD_LOGIC;
  signal \timer1_carry__5_n_1\ : STD_LOGIC;
  signal \timer1_carry__5_n_2\ : STD_LOGIC;
  signal \timer1_carry__5_n_3\ : STD_LOGIC;
  signal \timer1_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \timer1_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \timer1_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \timer1_carry__6_n_2\ : STD_LOGIC;
  signal \timer1_carry__6_n_3\ : STD_LOGIC;
  signal timer1_carry_i_1_n_0 : STD_LOGIC;
  signal timer1_carry_i_2_n_0 : STD_LOGIC;
  signal timer1_carry_i_3_n_0 : STD_LOGIC;
  signal timer1_carry_i_4_n_0 : STD_LOGIC;
  signal timer1_carry_n_0 : STD_LOGIC;
  signal timer1_carry_n_1 : STD_LOGIC;
  signal timer1_carry_n_2 : STD_LOGIC;
  signal timer1_carry_n_3 : STD_LOGIC;
  signal \timer[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \timer[10]_i_10_n_0\ : STD_LOGIC;
  signal \timer[10]_i_1_n_0\ : STD_LOGIC;
  signal \timer[10]_i_3_n_0\ : STD_LOGIC;
  signal \timer[10]_i_4_n_0\ : STD_LOGIC;
  signal \timer[10]_i_5_n_0\ : STD_LOGIC;
  signal \timer[10]_i_6_n_0\ : STD_LOGIC;
  signal \timer[10]_i_7_n_0\ : STD_LOGIC;
  signal \timer[10]_i_8_n_0\ : STD_LOGIC;
  signal \timer[10]_i_9_n_0\ : STD_LOGIC;
  signal \timer[31]_i_1_n_0\ : STD_LOGIC;
  signal tx_byte : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \tx_byte[0]_i_1_n_0\ : STD_LOGIC;
  signal \tx_byte[1]_i_1_n_0\ : STD_LOGIC;
  signal \tx_byte[2]_i_1_n_0\ : STD_LOGIC;
  signal \tx_byte[3]_i_1_n_0\ : STD_LOGIC;
  signal \tx_byte[4]_i_1_n_0\ : STD_LOGIC;
  signal \tx_byte[5]_i_1_n_0\ : STD_LOGIC;
  signal \tx_byte[6]_i_1_n_0\ : STD_LOGIC;
  signal \tx_byte[7]_i_1_n_0\ : STD_LOGIC;
  signal \tx_byte[7]_i_2_n_0\ : STD_LOGIC;
  signal \NLW_timer1_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_timer1_carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_return_state[0]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \FSM_return_state[2]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \FSM_return_state[3]_i_2\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \FSM_state[0]_i_2\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \FSM_state[1]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \FSM_state[1]_i_3\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \FSM_state[3]_i_3\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \byte_counter[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \byte_index[1]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \byte_index[2]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \byte_index[3]_i_2\ : label is "soft_lutpair1";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of timer1_carry : label is 35;
  attribute ADDER_THRESHOLD of \timer1_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \timer1_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \timer1_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \timer1_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \timer1_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \timer1_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \timer1_carry__6\ : label is 35;
  attribute SOFT_HLUTNM of \timer[10]_i_8\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \timer[4]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \timer[6]_i_1\ : label is "soft_lutpair5";
begin
  SCCB_ready <= \^sccb_ready\;
\FSM_return_state[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2322"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[3]\,
      I1 => \FSM_state_reg_n_0_[0]\,
      I2 => \FSM_state_reg_n_0_[1]\,
      I3 => \FSM_state_reg_n_0_[2]\,
      O => FSM_return_state(0)
    );
\FSM_return_state[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3C0D"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[2]\,
      I1 => \FSM_state_reg_n_0_[0]\,
      I2 => \FSM_state_reg_n_0_[1]\,
      I3 => \FSM_state_reg_n_0_[3]\,
      O => FSM_return_state(1)
    );
\FSM_return_state[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"14"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[3]\,
      I1 => \FSM_state_reg_n_0_[1]\,
      I2 => \FSM_state_reg_n_0_[2]\,
      O => FSM_return_state(2)
    );
\FSM_return_state[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0DFC"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[1]\,
      I1 => \FSM_state_reg_n_0_[0]\,
      I2 => \FSM_state_reg_n_0_[3]\,
      I3 => \FSM_state_reg_n_0_[2]\,
      O => \FSM_return_state[3]_i_1_n_0\
    );
\FSM_return_state[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5FC0"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[0]\,
      I1 => \FSM_state_reg_n_0_[2]\,
      I2 => \FSM_state_reg_n_0_[1]\,
      I3 => \FSM_state_reg_n_0_[3]\,
      O => FSM_return_state(3)
    );
\FSM_return_state_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_return_state[3]_i_1_n_0\,
      D => FSM_return_state(0),
      Q => \FSM_return_state_reg_n_0_[0]\,
      R => '0'
    );
\FSM_return_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_return_state[3]_i_1_n_0\,
      D => FSM_return_state(1),
      Q => \FSM_return_state_reg_n_0_[1]\,
      R => '0'
    );
\FSM_return_state_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_return_state[3]_i_1_n_0\,
      D => FSM_return_state(2),
      Q => \FSM_return_state_reg_n_0_[2]\,
      R => '0'
    );
\FSM_return_state_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_return_state[3]_i_1_n_0\,
      D => FSM_return_state(3),
      Q => \FSM_return_state_reg_n_0_[3]\,
      R => '0'
    );
\FSM_state[0]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF31010101"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[3]\,
      I1 => \FSM_state_reg_n_0_[0]\,
      I2 => \FSM_state_reg_n_0_[2]\,
      I3 => \FSM_state_reg_n_0_[1]\,
      I4 => \FSM_state[0]_i_2_n_0\,
      I5 => \FSM_state[0]_i_3_n_0\,
      O => FSM_state(0)
    );
\FSM_state[0]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFD"
    )
        port map (
      I0 => byte_index(3),
      I1 => byte_index(1),
      I2 => byte_index(2),
      I3 => byte_index(0),
      O => \FSM_state[0]_i_2_n_0\
    );
\FSM_state[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000004000000000"
    )
        port map (
      I0 => \FSM_state[1]_i_3_n_0\,
      I1 => \FSM_state_reg_n_0_[3]\,
      I2 => \FSM_state_reg_n_0_[2]\,
      I3 => \FSM_state_reg_n_0_[0]\,
      I4 => \FSM_state[3]_i_4_n_0\,
      I5 => \FSM_return_state_reg_n_0_[0]\,
      O => \FSM_state[0]_i_3_n_0\
    );
\FSM_state[1]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF00000002"
    )
        port map (
      I0 => \FSM_return_state_reg_n_0_[1]\,
      I1 => \FSM_state[3]_i_4_n_0\,
      I2 => \FSM_state_reg_n_0_[0]\,
      I3 => \FSM_state[1]_i_2_n_0\,
      I4 => \FSM_state[1]_i_3_n_0\,
      I5 => \tx_byte[7]_i_1_n_0\,
      O => FSM_state(1)
    );
\FSM_state[1]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[2]\,
      I1 => \FSM_state_reg_n_0_[3]\,
      O => \FSM_state[1]_i_2_n_0\
    );
\FSM_state[1]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => timer(31),
      I1 => timer(30),
      I2 => timer(29),
      I3 => timer(27),
      I4 => timer(28),
      O => \FSM_state[1]_i_3_n_0\
    );
\FSM_state[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFE0F0"
    )
        port map (
      I0 => \FSM_return_state_reg_n_0_[2]\,
      I1 => \FSM_state[3]_i_4_n_0\,
      I2 => \FSM_state_reg_n_0_[3]\,
      I3 => \FSM_state_reg_n_0_[2]\,
      I4 => \FSM_state_reg_n_0_[0]\,
      I5 => \FSM_state[2]_i_2_n_0\,
      O => FSM_state(2)
    );
\FSM_state[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF0F8000800F80"
    )
        port map (
      I0 => byte_counter(1),
      I1 => byte_counter(0),
      I2 => \FSM_state_reg_n_0_[1]\,
      I3 => \FSM_state_reg_n_0_[2]\,
      I4 => \FSM_state_reg_n_0_[3]\,
      I5 => \FSM_state[1]_i_3_n_0\,
      O => \FSM_state[2]_i_2_n_0\
    );
\FSM_state[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0F5FFFFE"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[1]\,
      I1 => SCCB_start,
      I2 => \FSM_state_reg_n_0_[3]\,
      I3 => \FSM_state_reg_n_0_[0]\,
      I4 => \FSM_state_reg_n_0_[2]\,
      O => \FSM_state[3]_i_1_n_0\
    );
\FSM_state[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFAFFFAFFFAFBFA"
    )
        port map (
      I0 => \FSM_state[3]_i_3_n_0\,
      I1 => \FSM_state_reg_n_0_[2]\,
      I2 => \FSM_state_reg_n_0_[0]\,
      I3 => \FSM_state_reg_n_0_[3]\,
      I4 => \FSM_state[3]_i_4_n_0\,
      I5 => \FSM_return_state_reg_n_0_[3]\,
      O => FSM_state(3)
    );
\FSM_state[3]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"88B8"
    )
        port map (
      I0 => \FSM_state[1]_i_3_n_0\,
      I1 => \FSM_state_reg_n_0_[3]\,
      I2 => \FSM_state_reg_n_0_[2]\,
      I3 => \FSM_state_reg_n_0_[1]\,
      O => \FSM_state[3]_i_3_n_0\
    );
\FSM_state[3]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \FSM_state[3]_i_5_n_0\,
      I1 => \FSM_state[3]_i_6_n_0\,
      I2 => \FSM_state[3]_i_7_n_0\,
      I3 => \FSM_state[3]_i_8_n_0\,
      I4 => \FSM_state[3]_i_9_n_0\,
      O => \FSM_state[3]_i_4_n_0\
    );
\FSM_state[3]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => timer(22),
      I1 => timer(21),
      I2 => timer(23),
      I3 => timer(19),
      I4 => timer(18),
      I5 => timer(20),
      O => \FSM_state[3]_i_5_n_0\
    );
\FSM_state[3]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => timer(4),
      I1 => timer(3),
      I2 => timer(5),
      I3 => timer(1),
      I4 => timer(0),
      I5 => timer(2),
      O => \FSM_state[3]_i_6_n_0\
    );
\FSM_state[3]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => timer(26),
      I1 => timer(24),
      I2 => timer(25),
      O => \FSM_state[3]_i_7_n_0\
    );
\FSM_state[3]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => timer(10),
      I1 => timer(9),
      I2 => timer(11),
      I3 => timer(7),
      I4 => timer(6),
      I5 => timer(8),
      O => \FSM_state[3]_i_8_n_0\
    );
\FSM_state[3]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => timer(16),
      I1 => timer(15),
      I2 => timer(17),
      I3 => timer(13),
      I4 => timer(12),
      I5 => timer(14),
      O => \FSM_state[3]_i_9_n_0\
    );
\FSM_state_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_state[3]_i_1_n_0\,
      D => FSM_state(0),
      Q => \FSM_state_reg_n_0_[0]\,
      R => '0'
    );
\FSM_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_state[3]_i_1_n_0\,
      D => FSM_state(1),
      Q => \FSM_state_reg_n_0_[1]\,
      R => '0'
    );
\FSM_state_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_state[3]_i_1_n_0\,
      D => FSM_state(2),
      Q => \FSM_state_reg_n_0_[2]\,
      R => '0'
    );
\FSM_state_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_state[3]_i_1_n_0\,
      D => FSM_state(3),
      Q => \FSM_state_reg_n_0_[3]\,
      R => '0'
    );
SIOC_oe_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EAFF0A00"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[1]\,
      I1 => \FSM_state_reg_n_0_[2]\,
      I2 => \FSM_state_reg_n_0_[3]\,
      I3 => \FSM_state_reg_n_0_[0]\,
      I4 => SCCB_SIOC_oe,
      O => SIOC_oe_i_1_n_0
    );
SIOC_oe_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => SIOC_oe_i_1_n_0,
      Q => SCCB_SIOC_oe,
      R => '0'
    );
SIOD_oe_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFEFBFF00020B30"
    )
        port map (
      I0 => SIOD_oe_i_2_n_0,
      I1 => \FSM_state_reg_n_0_[1]\,
      I2 => \FSM_state_reg_n_0_[0]\,
      I3 => \FSM_state_reg_n_0_[3]\,
      I4 => \FSM_state_reg_n_0_[2]\,
      I5 => SCCB_SIOD_oe,
      O => SIOD_oe_i_1_n_0
    );
SIOD_oe_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1111111011111111"
    )
        port map (
      I0 => tx_byte(7),
      I1 => \FSM_state_reg_n_0_[1]\,
      I2 => byte_index(0),
      I3 => byte_index(2),
      I4 => byte_index(1),
      I5 => byte_index(3),
      O => SIOD_oe_i_2_n_0
    );
SIOD_oe_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => SIOD_oe_i_1_n_0,
      Q => SCCB_SIOD_oe,
      R => '0'
    );
\byte_counter[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"DFFC0002"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[1]\,
      I1 => \FSM_state_reg_n_0_[2]\,
      I2 => \FSM_state_reg_n_0_[0]\,
      I3 => \FSM_state_reg_n_0_[3]\,
      I4 => byte_counter(0),
      O => \byte_counter[0]_i_1_n_0\
    );
\byte_counter[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F3FFFFF400000008"
    )
        port map (
      I0 => byte_counter(0),
      I1 => \FSM_state_reg_n_0_[1]\,
      I2 => \FSM_state_reg_n_0_[2]\,
      I3 => \FSM_state_reg_n_0_[0]\,
      I4 => \FSM_state_reg_n_0_[3]\,
      I5 => byte_counter(1),
      O => \byte_counter[1]_i_1_n_0\
    );
\byte_counter_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \byte_counter[0]_i_1_n_0\,
      Q => byte_counter(0),
      R => '0'
    );
\byte_counter_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \byte_counter[1]_i_1_n_0\,
      Q => byte_counter(1),
      R => '0'
    );
\byte_index[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[2]\,
      I1 => byte_index(0),
      O => \byte_index[0]_i_1_n_0\
    );
\byte_index[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => byte_index(0),
      I1 => \FSM_state_reg_n_0_[2]\,
      I2 => byte_index(1),
      O => \byte_index[1]_i_1_n_0\
    );
\byte_index[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7080"
    )
        port map (
      I0 => byte_index(1),
      I1 => byte_index(0),
      I2 => \FSM_state_reg_n_0_[2]\,
      I3 => byte_index(2),
      O => \byte_index[2]_i_1_n_0\
    );
\byte_index[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"000B"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[1]\,
      I1 => \FSM_state_reg_n_0_[2]\,
      I2 => \FSM_state_reg_n_0_[0]\,
      I3 => \FSM_state_reg_n_0_[3]\,
      O => \byte_index[3]_i_1_n_0\
    );
\byte_index[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7F008000"
    )
        port map (
      I0 => byte_index(0),
      I1 => byte_index(1),
      I2 => byte_index(2),
      I3 => \FSM_state_reg_n_0_[2]\,
      I4 => byte_index(3),
      O => \byte_index[3]_i_2_n_0\
    );
\byte_index_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \byte_index[3]_i_1_n_0\,
      D => \byte_index[0]_i_1_n_0\,
      Q => byte_index(0),
      R => '0'
    );
\byte_index_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \byte_index[3]_i_1_n_0\,
      D => \byte_index[1]_i_1_n_0\,
      Q => byte_index(1),
      R => '0'
    );
\byte_index_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \byte_index[3]_i_1_n_0\,
      D => \byte_index[2]_i_1_n_0\,
      Q => byte_index(2),
      R => '0'
    );
\byte_index_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \byte_index[3]_i_1_n_0\,
      D => \byte_index[3]_i_2_n_0\,
      Q => byte_index(3),
      R => '0'
    );
\latched_address_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => latched_data,
      D => \latched_address_reg[7]_0\(0),
      Q => latched_address(0),
      R => '0'
    );
\latched_address_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => latched_data,
      D => \latched_address_reg[7]_0\(1),
      Q => latched_address(1),
      R => '0'
    );
\latched_address_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => latched_data,
      D => \latched_address_reg[7]_0\(2),
      Q => latched_address(2),
      R => '0'
    );
\latched_address_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => latched_data,
      D => \latched_address_reg[7]_0\(3),
      Q => latched_address(3),
      R => '0'
    );
\latched_address_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => latched_data,
      D => \latched_address_reg[7]_0\(4),
      Q => latched_address(4),
      R => '0'
    );
\latched_address_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => latched_data,
      D => \latched_address_reg[7]_0\(5),
      Q => latched_address(5),
      R => '0'
    );
\latched_address_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => latched_data,
      D => \latched_address_reg[7]_0\(6),
      Q => latched_address(6),
      R => '0'
    );
\latched_address_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => latched_data,
      D => \latched_address_reg[7]_0\(7),
      Q => latched_address(7),
      R => '0'
    );
\latched_data[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000010"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[0]\,
      I1 => \FSM_state_reg_n_0_[3]\,
      I2 => SCCB_start,
      I3 => \FSM_state_reg_n_0_[2]\,
      I4 => \FSM_state_reg_n_0_[1]\,
      O => latched_data
    );
\latched_data_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => latched_data,
      D => Q(0),
      Q => \latched_data_reg_n_0_[0]\,
      R => '0'
    );
\latched_data_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => latched_data,
      D => Q(1),
      Q => \latched_data_reg_n_0_[1]\,
      R => '0'
    );
\latched_data_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => latched_data,
      D => Q(2),
      Q => \latched_data_reg_n_0_[2]\,
      R => '0'
    );
\latched_data_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => latched_data,
      D => Q(3),
      Q => \latched_data_reg_n_0_[3]\,
      R => '0'
    );
\latched_data_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => latched_data,
      D => Q(4),
      Q => \latched_data_reg_n_0_[4]\,
      R => '0'
    );
\latched_data_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => latched_data,
      D => Q(5),
      Q => \latched_data_reg_n_0_[5]\,
      R => '0'
    );
\latched_data_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => latched_data,
      D => Q(6),
      Q => \latched_data_reg_n_0_[6]\,
      R => '0'
    );
\latched_data_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => latched_data,
      D => Q(7),
      Q => \latched_data_reg_n_0_[7]\,
      R => '0'
    );
ready_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFD00000001"
    )
        port map (
      I0 => SCCB_start,
      I1 => \FSM_state_reg_n_0_[2]\,
      I2 => \FSM_state_reg_n_0_[1]\,
      I3 => \FSM_state_reg_n_0_[3]\,
      I4 => \FSM_state_reg_n_0_[0]\,
      I5 => \^sccb_ready\,
      O => ready_i_1_n_0
    );
ready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => '1',
      D => ready_i_1_n_0,
      Q => \^sccb_ready\,
      R => '0'
    );
sioc_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => '0',
      I1 => SCCB_SIOC_oe,
      I2 => '0',
      I3 => '0',
      I4 => '0',
      I5 => '0',
      O => sioc
    );
siod_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => '0',
      I1 => SCCB_SIOD_oe,
      I2 => '0',
      I3 => '0',
      I4 => '0',
      I5 => '0',
      O => siod
    );
timer1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => timer1_carry_n_0,
      CO(2) => timer1_carry_n_1,
      CO(1) => timer1_carry_n_2,
      CO(0) => timer1_carry_n_3,
      CYINIT => timer(0),
      DI(3 downto 0) => timer(4 downto 1),
      O(3 downto 0) => data0(4 downto 1),
      S(3) => timer1_carry_i_1_n_0,
      S(2) => timer1_carry_i_2_n_0,
      S(1) => timer1_carry_i_3_n_0,
      S(0) => timer1_carry_i_4_n_0
    );
\timer1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => timer1_carry_n_0,
      CO(3) => \timer1_carry__0_n_0\,
      CO(2) => \timer1_carry__0_n_1\,
      CO(1) => \timer1_carry__0_n_2\,
      CO(0) => \timer1_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => timer(8 downto 5),
      O(3 downto 0) => data0(8 downto 5),
      S(3) => \timer1_carry__0_i_1_n_0\,
      S(2) => \timer1_carry__0_i_2_n_0\,
      S(1) => \timer1_carry__0_i_3_n_0\,
      S(0) => \timer1_carry__0_i_4_n_0\
    );
\timer1_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(8),
      O => \timer1_carry__0_i_1_n_0\
    );
\timer1_carry__0_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(7),
      O => \timer1_carry__0_i_2_n_0\
    );
\timer1_carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(6),
      O => \timer1_carry__0_i_3_n_0\
    );
\timer1_carry__0_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(5),
      O => \timer1_carry__0_i_4_n_0\
    );
\timer1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer1_carry__0_n_0\,
      CO(3) => \timer1_carry__1_n_0\,
      CO(2) => \timer1_carry__1_n_1\,
      CO(1) => \timer1_carry__1_n_2\,
      CO(0) => \timer1_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => timer(12 downto 9),
      O(3 downto 0) => data0(12 downto 9),
      S(3) => \timer1_carry__1_i_1_n_0\,
      S(2) => \timer1_carry__1_i_2_n_0\,
      S(1) => \timer1_carry__1_i_3_n_0\,
      S(0) => \timer1_carry__1_i_4_n_0\
    );
\timer1_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(12),
      O => \timer1_carry__1_i_1_n_0\
    );
\timer1_carry__1_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(11),
      O => \timer1_carry__1_i_2_n_0\
    );
\timer1_carry__1_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(10),
      O => \timer1_carry__1_i_3_n_0\
    );
\timer1_carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(9),
      O => \timer1_carry__1_i_4_n_0\
    );
\timer1_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer1_carry__1_n_0\,
      CO(3) => \timer1_carry__2_n_0\,
      CO(2) => \timer1_carry__2_n_1\,
      CO(1) => \timer1_carry__2_n_2\,
      CO(0) => \timer1_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => timer(16 downto 13),
      O(3 downto 0) => data0(16 downto 13),
      S(3) => \timer1_carry__2_i_1_n_0\,
      S(2) => \timer1_carry__2_i_2_n_0\,
      S(1) => \timer1_carry__2_i_3_n_0\,
      S(0) => \timer1_carry__2_i_4_n_0\
    );
\timer1_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(16),
      O => \timer1_carry__2_i_1_n_0\
    );
\timer1_carry__2_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(15),
      O => \timer1_carry__2_i_2_n_0\
    );
\timer1_carry__2_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(14),
      O => \timer1_carry__2_i_3_n_0\
    );
\timer1_carry__2_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(13),
      O => \timer1_carry__2_i_4_n_0\
    );
\timer1_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer1_carry__2_n_0\,
      CO(3) => \timer1_carry__3_n_0\,
      CO(2) => \timer1_carry__3_n_1\,
      CO(1) => \timer1_carry__3_n_2\,
      CO(0) => \timer1_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => timer(20 downto 17),
      O(3 downto 0) => data0(20 downto 17),
      S(3) => \timer1_carry__3_i_1_n_0\,
      S(2) => \timer1_carry__3_i_2_n_0\,
      S(1) => \timer1_carry__3_i_3_n_0\,
      S(0) => \timer1_carry__3_i_4_n_0\
    );
\timer1_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(20),
      O => \timer1_carry__3_i_1_n_0\
    );
\timer1_carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(19),
      O => \timer1_carry__3_i_2_n_0\
    );
\timer1_carry__3_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(18),
      O => \timer1_carry__3_i_3_n_0\
    );
\timer1_carry__3_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(17),
      O => \timer1_carry__3_i_4_n_0\
    );
\timer1_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer1_carry__3_n_0\,
      CO(3) => \timer1_carry__4_n_0\,
      CO(2) => \timer1_carry__4_n_1\,
      CO(1) => \timer1_carry__4_n_2\,
      CO(0) => \timer1_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => timer(24 downto 21),
      O(3 downto 0) => data0(24 downto 21),
      S(3) => \timer1_carry__4_i_1_n_0\,
      S(2) => \timer1_carry__4_i_2_n_0\,
      S(1) => \timer1_carry__4_i_3_n_0\,
      S(0) => \timer1_carry__4_i_4_n_0\
    );
\timer1_carry__4_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(24),
      O => \timer1_carry__4_i_1_n_0\
    );
\timer1_carry__4_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(23),
      O => \timer1_carry__4_i_2_n_0\
    );
\timer1_carry__4_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(22),
      O => \timer1_carry__4_i_3_n_0\
    );
\timer1_carry__4_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(21),
      O => \timer1_carry__4_i_4_n_0\
    );
\timer1_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer1_carry__4_n_0\,
      CO(3) => \timer1_carry__5_n_0\,
      CO(2) => \timer1_carry__5_n_1\,
      CO(1) => \timer1_carry__5_n_2\,
      CO(0) => \timer1_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => timer(28 downto 25),
      O(3 downto 0) => data0(28 downto 25),
      S(3) => \timer1_carry__5_i_1_n_0\,
      S(2) => \timer1_carry__5_i_2_n_0\,
      S(1) => \timer1_carry__5_i_3_n_0\,
      S(0) => \timer1_carry__5_i_4_n_0\
    );
\timer1_carry__5_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(28),
      O => \timer1_carry__5_i_1_n_0\
    );
\timer1_carry__5_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(27),
      O => \timer1_carry__5_i_2_n_0\
    );
\timer1_carry__5_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(26),
      O => \timer1_carry__5_i_3_n_0\
    );
\timer1_carry__5_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(25),
      O => \timer1_carry__5_i_4_n_0\
    );
\timer1_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer1_carry__5_n_0\,
      CO(3 downto 2) => \NLW_timer1_carry__6_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \timer1_carry__6_n_2\,
      CO(0) => \timer1_carry__6_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => timer(30 downto 29),
      O(3) => \NLW_timer1_carry__6_O_UNCONNECTED\(3),
      O(2 downto 0) => data0(31 downto 29),
      S(3) => '0',
      S(2) => \timer1_carry__6_i_1_n_0\,
      S(1) => \timer1_carry__6_i_2_n_0\,
      S(0) => \timer1_carry__6_i_3_n_0\
    );
\timer1_carry__6_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(31),
      O => \timer1_carry__6_i_1_n_0\
    );
\timer1_carry__6_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(30),
      O => \timer1_carry__6_i_2_n_0\
    );
\timer1_carry__6_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(29),
      O => \timer1_carry__6_i_3_n_0\
    );
timer1_carry_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(4),
      O => timer1_carry_i_1_n_0
    );
timer1_carry_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(3),
      O => timer1_carry_i_2_n_0
    );
timer1_carry_i_3: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(2),
      O => timer1_carry_i_3_n_0
    );
timer1_carry_i_4: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(1),
      O => timer1_carry_i_4_n_0
    );
\timer[0]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timer(0),
      O => \timer[0]_i_1__0_n_0\
    );
\timer[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1FDC"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[1]\,
      I1 => \FSM_state_reg_n_0_[0]\,
      I2 => \FSM_state_reg_n_0_[2]\,
      I3 => \FSM_state_reg_n_0_[3]\,
      O => \timer[10]_i_1_n_0\
    );
\timer[10]_i_10\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => timer(17),
      I1 => timer(24),
      I2 => timer(27),
      I3 => timer(19),
      I4 => timer(16),
      O => \timer[10]_i_10_n_0\
    );
\timer[10]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80808000000000"
    )
        port map (
      I0 => \timer[10]_i_3_n_0\,
      I1 => data0(10),
      I2 => \FSM_state_reg_n_0_[2]\,
      I3 => \FSM_state_reg_n_0_[1]\,
      I4 => \FSM_state_reg_n_0_[0]\,
      I5 => \FSM_state_reg_n_0_[3]\,
      O => p_1_in(10)
    );
\timer[10]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \timer[10]_i_4_n_0\,
      I1 => timer(14),
      I2 => timer(15),
      I3 => \timer[10]_i_5_n_0\,
      I4 => \timer[10]_i_6_n_0\,
      O => \timer[10]_i_3_n_0\
    );
\timer[10]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \timer[10]_i_7_n_0\,
      I1 => timer(5),
      I2 => timer(4),
      I3 => timer(3),
      I4 => timer(2),
      O => \timer[10]_i_4_n_0\
    );
\timer[10]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => timer(25),
      I1 => timer(22),
      I2 => \timer[10]_i_8_n_0\,
      I3 => timer(26),
      I4 => \timer[10]_i_9_n_0\,
      I5 => \timer[10]_i_10_n_0\,
      O => \timer[10]_i_5_n_0\
    );
\timer[10]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => timer(6),
      I1 => timer(7),
      I2 => timer(8),
      I3 => timer(9),
      O => \timer[10]_i_6_n_0\
    );
\timer[10]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => timer(13),
      I1 => timer(12),
      I2 => timer(11),
      I3 => timer(10),
      I4 => timer(0),
      I5 => timer(1),
      O => \timer[10]_i_7_n_0\
    );
\timer[10]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => timer(30),
      I1 => timer(31),
      I2 => timer(29),
      I3 => timer(28),
      O => \timer[10]_i_8_n_0\
    );
\timer[10]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => timer(21),
      I1 => timer(18),
      I2 => timer(23),
      I3 => timer(20),
      O => \timer[10]_i_9_n_0\
    );
\timer[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F0FFFFF08FF0FFF"
    )
        port map (
      I0 => \timer[10]_i_3_n_0\,
      I1 => data0(1),
      I2 => \FSM_state_reg_n_0_[0]\,
      I3 => \FSM_state_reg_n_0_[2]\,
      I4 => \FSM_state_reg_n_0_[3]\,
      I5 => \FSM_state_reg_n_0_[1]\,
      O => p_1_in(1)
    );
\timer[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FF000000800000"
    )
        port map (
      I0 => \timer[10]_i_3_n_0\,
      I1 => \FSM_state_reg_n_0_[3]\,
      I2 => data0(2),
      I3 => \FSM_state_reg_n_0_[1]\,
      I4 => \FSM_state_reg_n_0_[2]\,
      I5 => \FSM_state_reg_n_0_[0]\,
      O => p_1_in(2)
    );
\timer[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0FBA1FBA"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[0]\,
      I1 => \FSM_state_reg_n_0_[1]\,
      I2 => \FSM_state_reg_n_0_[2]\,
      I3 => \FSM_state_reg_n_0_[3]\,
      I4 => \timer[10]_i_3_n_0\,
      O => \timer[31]_i_1_n_0\
    );
\timer[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F0FFFFF08FF0FFF"
    )
        port map (
      I0 => \timer[10]_i_3_n_0\,
      I1 => data0(3),
      I2 => \FSM_state_reg_n_0_[0]\,
      I3 => \FSM_state_reg_n_0_[2]\,
      I4 => \FSM_state_reg_n_0_[3]\,
      I5 => \FSM_state_reg_n_0_[1]\,
      O => p_1_in(3)
    );
\timer[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8FFF"
    )
        port map (
      I0 => \timer[10]_i_3_n_0\,
      I1 => data0(4),
      I2 => \FSM_state_reg_n_0_[3]\,
      I3 => \FSM_state_reg_n_0_[2]\,
      O => p_1_in(4)
    );
\timer[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"08F8FFFF0FFFFFFF"
    )
        port map (
      I0 => \timer[10]_i_3_n_0\,
      I1 => data0(5),
      I2 => \FSM_state_reg_n_0_[1]\,
      I3 => \FSM_state_reg_n_0_[0]\,
      I4 => \FSM_state_reg_n_0_[3]\,
      I5 => \FSM_state_reg_n_0_[2]\,
      O => p_1_in(5)
    );
\timer[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8FFF"
    )
        port map (
      I0 => \timer[10]_i_3_n_0\,
      I1 => data0(6),
      I2 => \FSM_state_reg_n_0_[3]\,
      I3 => \FSM_state_reg_n_0_[2]\,
      O => p_1_in(6)
    );
\timer[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8FFF"
    )
        port map (
      I0 => \timer[10]_i_3_n_0\,
      I1 => data0(7),
      I2 => \FSM_state_reg_n_0_[3]\,
      I3 => \FSM_state_reg_n_0_[2]\,
      O => p_1_in(7)
    );
\timer[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A0A0A0A0EA00AA00"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[0]\,
      I1 => \timer[10]_i_3_n_0\,
      I2 => \FSM_state_reg_n_0_[3]\,
      I3 => \FSM_state_reg_n_0_[2]\,
      I4 => data0(8),
      I5 => \FSM_state_reg_n_0_[1]\,
      O => p_1_in(8)
    );
\timer[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8F80808000000000"
    )
        port map (
      I0 => \timer[10]_i_3_n_0\,
      I1 => data0(9),
      I2 => \FSM_state_reg_n_0_[2]\,
      I3 => \FSM_state_reg_n_0_[1]\,
      I4 => \FSM_state_reg_n_0_[0]\,
      I5 => \FSM_state_reg_n_0_[3]\,
      O => p_1_in(9)
    );
\timer_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => \timer[0]_i_1__0_n_0\,
      Q => timer(0),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => p_1_in(10),
      Q => timer(10),
      R => '0'
    );
\timer_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(11),
      Q => timer(11),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(12),
      Q => timer(12),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(13),
      Q => timer(13),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(14),
      Q => timer(14),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(15),
      Q => timer(15),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(16),
      Q => timer(16),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(17),
      Q => timer(17),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(18),
      Q => timer(18),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(19),
      Q => timer(19),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => p_1_in(1),
      Q => timer(1),
      R => '0'
    );
\timer_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(20),
      Q => timer(20),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(21),
      Q => timer(21),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(22),
      Q => timer(22),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(23),
      Q => timer(23),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(24),
      Q => timer(24),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(25),
      Q => timer(25),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(26),
      Q => timer(26),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(27),
      Q => timer(27),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(28),
      Q => timer(28),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(29),
      Q => timer(29),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => p_1_in(2),
      Q => timer(2),
      R => '0'
    );
\timer_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(30),
      Q => timer(30),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => data0(31),
      Q => timer(31),
      R => \timer[31]_i_1_n_0\
    );
\timer_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => p_1_in(3),
      Q => timer(3),
      R => '0'
    );
\timer_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => p_1_in(4),
      Q => timer(4),
      R => '0'
    );
\timer_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => p_1_in(5),
      Q => timer(5),
      R => '0'
    );
\timer_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => p_1_in(6),
      Q => timer(6),
      R => '0'
    );
\timer_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => p_1_in(7),
      Q => timer(7),
      R => '0'
    );
\timer_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => p_1_in(8),
      Q => timer(8),
      R => '0'
    );
\timer_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \timer[10]_i_1_n_0\,
      D => p_1_in(9),
      Q => timer(9),
      R => '0'
    );
\tx_byte[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0C0A00"
    )
        port map (
      I0 => \latched_data_reg_n_0_[0]\,
      I1 => latched_address(0),
      I2 => \FSM_state_reg_n_0_[2]\,
      I3 => byte_counter(1),
      I4 => byte_counter(0),
      O => \tx_byte[0]_i_1_n_0\
    );
\tx_byte[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CACFCAC0CACFCACF"
    )
        port map (
      I0 => \latched_data_reg_n_0_[1]\,
      I1 => tx_byte(0),
      I2 => \FSM_state_reg_n_0_[2]\,
      I3 => byte_counter(1),
      I4 => latched_address(1),
      I5 => byte_counter(0),
      O => \tx_byte[1]_i_1_n_0\
    );
\tx_byte[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFEC200000EC20"
    )
        port map (
      I0 => byte_counter(0),
      I1 => byte_counter(1),
      I2 => latched_address(2),
      I3 => \latched_data_reg_n_0_[2]\,
      I4 => \FSM_state_reg_n_0_[2]\,
      I5 => tx_byte(1),
      O => \tx_byte[2]_i_1_n_0\
    );
\tx_byte[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFEC200000EC20"
    )
        port map (
      I0 => byte_counter(0),
      I1 => byte_counter(1),
      I2 => latched_address(3),
      I3 => \latched_data_reg_n_0_[3]\,
      I4 => \FSM_state_reg_n_0_[2]\,
      I5 => tx_byte(2),
      O => \tx_byte[3]_i_1_n_0\
    );
\tx_byte[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFEC200000EC20"
    )
        port map (
      I0 => byte_counter(0),
      I1 => byte_counter(1),
      I2 => latched_address(4),
      I3 => \latched_data_reg_n_0_[4]\,
      I4 => \FSM_state_reg_n_0_[2]\,
      I5 => tx_byte(3),
      O => \tx_byte[4]_i_1_n_0\
    );
\tx_byte[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFEC200000EC20"
    )
        port map (
      I0 => byte_counter(0),
      I1 => byte_counter(1),
      I2 => latched_address(5),
      I3 => \latched_data_reg_n_0_[5]\,
      I4 => \FSM_state_reg_n_0_[2]\,
      I5 => tx_byte(4),
      O => \tx_byte[5]_i_1_n_0\
    );
\tx_byte[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CACFCAC0CACFCACF"
    )
        port map (
      I0 => \latched_data_reg_n_0_[6]\,
      I1 => tx_byte(5),
      I2 => \FSM_state_reg_n_0_[2]\,
      I3 => byte_counter(1),
      I4 => latched_address(6),
      I5 => byte_counter(0),
      O => \tx_byte[6]_i_1_n_0\
    );
\tx_byte[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => \FSM_state_reg_n_0_[1]\,
      I1 => \FSM_state_reg_n_0_[3]\,
      I2 => \FSM_state_reg_n_0_[0]\,
      O => \tx_byte[7]_i_1_n_0\
    );
\tx_byte[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFEC200000EC20"
    )
        port map (
      I0 => byte_counter(0),
      I1 => byte_counter(1),
      I2 => latched_address(7),
      I3 => \latched_data_reg_n_0_[7]\,
      I4 => \FSM_state_reg_n_0_[2]\,
      I5 => tx_byte(6),
      O => \tx_byte[7]_i_2_n_0\
    );
\tx_byte_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \tx_byte[7]_i_1_n_0\,
      D => \tx_byte[0]_i_1_n_0\,
      Q => tx_byte(0),
      R => '0'
    );
\tx_byte_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \tx_byte[7]_i_1_n_0\,
      D => \tx_byte[1]_i_1_n_0\,
      Q => tx_byte(1),
      R => '0'
    );
\tx_byte_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \tx_byte[7]_i_1_n_0\,
      D => \tx_byte[2]_i_1_n_0\,
      Q => tx_byte(2),
      R => '0'
    );
\tx_byte_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \tx_byte[7]_i_1_n_0\,
      D => \tx_byte[3]_i_1_n_0\,
      Q => tx_byte(3),
      R => '0'
    );
\tx_byte_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \tx_byte[7]_i_1_n_0\,
      D => \tx_byte[4]_i_1_n_0\,
      Q => tx_byte(4),
      R => '0'
    );
\tx_byte_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \tx_byte[7]_i_1_n_0\,
      D => \tx_byte[5]_i_1_n_0\,
      Q => tx_byte(5),
      R => '0'
    );
\tx_byte_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \tx_byte[7]_i_1_n_0\,
      D => \tx_byte[6]_i_1_n_0\,
      Q => tx_byte(6),
      R => '0'
    );
\tx_byte_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \tx_byte[7]_i_1_n_0\,
      D => \tx_byte[7]_i_2_n_0\,
      Q => tx_byte(7),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ov7670_top_camera_configure_0_0_camera_configure is
  port (
    sioc : out STD_LOGIC;
    siod : out STD_LOGIC;
    done : out STD_LOGIC;
    clk : in STD_LOGIC;
    reset : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of ov7670_top_camera_configure_0_0_camera_configure : entity is "camera_configure";
end ov7670_top_camera_configure_0_0_camera_configure;

architecture STRUCTURE of ov7670_top_camera_configure_0_0_camera_configure is
  signal FSM_state : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal SCCB_addr : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal SCCB_data : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal SCCB_ready : STD_LOGIC;
  signal SCCB_start : STD_LOGIC;
  signal config_1_n_10 : STD_LOGIC;
  signal config_1_n_11 : STD_LOGIC;
  signal config_1_n_12 : STD_LOGIC;
  signal config_1_n_13 : STD_LOGIC;
  signal config_1_n_14 : STD_LOGIC;
  signal config_1_n_15 : STD_LOGIC;
  signal config_1_n_16 : STD_LOGIC;
  signal config_1_n_17 : STD_LOGIC;
  signal config_1_n_18 : STD_LOGIC;
  signal config_1_n_19 : STD_LOGIC;
  signal config_1_n_20 : STD_LOGIC;
  signal config_1_n_21 : STD_LOGIC;
  signal config_1_n_4 : STD_LOGIC;
  signal config_1_n_5 : STD_LOGIC;
  signal config_1_n_6 : STD_LOGIC;
  signal config_1_n_7 : STD_LOGIC;
  signal config_1_n_8 : STD_LOGIC;
  signal config_1_n_9 : STD_LOGIC;
  signal rom1_n_0 : STD_LOGIC;
  signal rom1_n_1 : STD_LOGIC;
  signal rom1_n_2 : STD_LOGIC;
  signal rom1_n_24 : STD_LOGIC;
  signal rom1_n_25 : STD_LOGIC;
  signal rom1_n_3 : STD_LOGIC;
  signal rom1_n_4 : STD_LOGIC;
  signal rom1_n_5 : STD_LOGIC;
  signal rom1_n_6 : STD_LOGIC;
  signal rom1_n_7 : STD_LOGIC;
  signal rom_dout : STD_LOGIC_VECTOR ( 15 downto 0 );
begin
SCCB1: entity work.ov7670_top_camera_configure_0_0_SCCB_interface
     port map (
      Q(7 downto 0) => SCCB_data(7 downto 0),
      SCCB_ready => SCCB_ready,
      SCCB_start => SCCB_start,
      clk => clk,
      \latched_address_reg[7]_0\(7 downto 0) => SCCB_addr(7 downto 0),
      sioc => sioc,
      siod => siod
    );
config_1: entity work.ov7670_top_camera_configure_0_0_OV7670_config
     port map (
      E(0) => rom1_n_7,
      FSM_state(1 downto 0) => FSM_state(1 downto 0),
      \FSM_state_reg[0]_0\ => config_1_n_20,
      \FSM_state_reg[0]_1\ => rom1_n_0,
      \FSM_state_reg[1]_0\ => rom1_n_2,
      Q(7 downto 0) => SCCB_addr(7 downto 0),
      \SCCB_interface_data_reg[7]_0\(7 downto 0) => SCCB_data(7 downto 0),
      SCCB_ready => SCCB_ready,
      SCCB_start => SCCB_start,
      clk => clk,
      done => done,
      reset => reset,
      \rom_addr_reg[0]_0\ => config_1_n_11,
      \rom_addr_reg[0]_1\ => config_1_n_12,
      \rom_addr_reg[0]_2\ => config_1_n_17,
      \rom_addr_reg[0]_3\ => config_1_n_18,
      \rom_addr_reg[0]_4\ => rom1_n_25,
      \rom_addr_reg[1]_0\ => config_1_n_7,
      \rom_addr_reg[2]_0\ => config_1_n_4,
      \rom_addr_reg[2]_1\ => config_1_n_14,
      \rom_addr_reg[2]_2\ => config_1_n_16,
      \rom_addr_reg[3]_0\ => config_1_n_5,
      \rom_addr_reg[3]_1\ => config_1_n_6,
      \rom_addr_reg[3]_2\ => config_1_n_8,
      \rom_addr_reg[3]_3\ => config_1_n_9,
      \rom_addr_reg[3]_4\ => config_1_n_10,
      \rom_addr_reg[3]_5\ => config_1_n_13,
      \rom_addr_reg[3]_6\ => config_1_n_15,
      \rom_addr_reg[3]_7\ => config_1_n_19,
      \rom_addr_reg[5]_0\ => config_1_n_21,
      rom_dout(15 downto 0) => rom_dout(15 downto 0),
      \timer_reg[0]_0\ => rom1_n_5,
      \timer_reg[0]_1\ => rom1_n_6,
      \timer_reg[31]_0\ => rom1_n_4,
      \timer_reg[31]_1\ => rom1_n_3,
      \timer_reg[6]_0\ => rom1_n_24,
      \timer_reg[6]_1\ => rom1_n_1
    );
rom1: entity work.ov7670_top_camera_configure_0_0_OV7670_config_rom
     port map (
      E(0) => rom1_n_7,
      FSM_state(1 downto 0) => FSM_state(1 downto 0),
      \FSM_state_reg[0]\ => rom1_n_6,
      \SCCB_interface_data_reg[0]\ => config_1_n_20,
      SCCB_ready => SCCB_ready,
      clk => clk,
      \dout_reg[0]_0\ => rom1_n_5,
      \dout_reg[0]_1\ => rom1_n_24,
      \dout_reg[0]_2\ => config_1_n_4,
      \dout_reg[10]_0\ => config_1_n_15,
      \dout_reg[11]_0\ => config_1_n_7,
      \dout_reg[12]_0\ => config_1_n_10,
      \dout_reg[13]_0\ => config_1_n_17,
      \dout_reg[14]_0\ => config_1_n_18,
      \dout_reg[15]_0\ => config_1_n_21,
      \dout_reg[15]_1\ => config_1_n_19,
      \dout_reg[1]_0\ => rom1_n_4,
      \dout_reg[1]_1\ => rom1_n_25,
      \dout_reg[1]_2\ => config_1_n_14,
      \dout_reg[2]_0\ => config_1_n_12,
      \dout_reg[3]_0\ => config_1_n_16,
      \dout_reg[4]_0\ => config_1_n_6,
      \dout_reg[5]_0\ => config_1_n_8,
      \dout_reg[6]_0\ => config_1_n_11,
      \dout_reg[7]_0\ => config_1_n_13,
      \dout_reg[8]_0\ => config_1_n_9,
      \dout_reg[9]_0\ => rom1_n_1,
      \dout_reg[9]_1\ => config_1_n_5,
      ready_reg => rom1_n_2,
      ready_reg_0 => rom1_n_3,
      reset => reset,
      reset_0 => rom1_n_0,
      rom_dout(15 downto 0) => rom_dout(15 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity ov7670_top_camera_configure_0_0 is
  port (
    clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    sioc : out STD_LOGIC;
    siod : inout STD_LOGIC;
    done : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of ov7670_top_camera_configure_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of ov7670_top_camera_configure_0_0 : entity is "ov7670_top_camera_configure_0_0,camera_configure,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of ov7670_top_camera_configure_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of ov7670_top_camera_configure_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of ov7670_top_camera_configure_0_0 : entity is "camera_configure,Vivado 2025.1";
end ov7670_top_camera_configure_0_0;

architecture STRUCTURE of ov7670_top_camera_configure_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of reset : signal is "xilinx.com:signal:reset:1.0 reset RST";
  attribute X_INTERFACE_MODE of reset : signal is "slave";
  attribute X_INTERFACE_PARAMETER of reset : signal is "XIL_INTERFACENAME reset, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
inst: entity work.ov7670_top_camera_configure_0_0_camera_configure
     port map (
      clk => clk,
      done => done,
      reset => reset,
      sioc => sioc,
      siod => siod
    );
end STRUCTURE;
