-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
-- Date        : Sun Nov 30 14:47:58 2025
-- Host        : Rain running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/chr39/Desktop/DDC-verilog/Final_assign/Final_assign.gen/sources_1/bd/design_1/ip/design_1_video_timings_0_0/design_1_video_timings_0_0_sim_netlist.vhdl
-- Design      : design_1_video_timings_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_video_timings_0_0_video_timings is
  port (
    Q : out STD_LOGIC_VECTOR ( 9 downto 0 );
    oCountH : out STD_LOGIC_VECTOR ( 9 downto 0 );
    oHs : out STD_LOGIC;
    oVs : out STD_LOGIC;
    iRst : in STD_LOGIC;
    iClk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_video_timings_0_0_video_timings : entity is "video_timings";
end design_1_video_timings_0_0_video_timings;

architecture STRUCTURE of design_1_video_timings_0_0_video_timings is
  signal \^q\ : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \^ocounth\ : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \oCountH_current[9]_i_1_n_0\ : STD_LOGIC;
  signal \oCountH_current[9]_i_3_n_0\ : STD_LOGIC;
  signal \oCountH_current[9]_i_4_n_0\ : STD_LOGIC;
  signal oCountH_next : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal oCountV_current : STD_LOGIC;
  signal \oCountV_current[0]_i_1_n_0\ : STD_LOGIC;
  signal \oCountV_current[1]_i_1_n_0\ : STD_LOGIC;
  signal \oCountV_current[2]_i_1_n_0\ : STD_LOGIC;
  signal \oCountV_current[3]_i_1_n_0\ : STD_LOGIC;
  signal \oCountV_current[3]_i_2_n_0\ : STD_LOGIC;
  signal \oCountV_current[4]_i_1_n_0\ : STD_LOGIC;
  signal \oCountV_current[5]_i_1_n_0\ : STD_LOGIC;
  signal \oCountV_current[6]_i_1_n_0\ : STD_LOGIC;
  signal \oCountV_current[7]_i_1_n_0\ : STD_LOGIC;
  signal \oCountV_current[8]_i_1_n_0\ : STD_LOGIC;
  signal \oCountV_current[8]_i_2_n_0\ : STD_LOGIC;
  signal \oCountV_current[9]_i_2_n_0\ : STD_LOGIC;
  signal \oCountV_current[9]_i_3_n_0\ : STD_LOGIC;
  signal \oCountV_current[9]_i_4_n_0\ : STD_LOGIC;
  signal \oCountV_current[9]_i_5_n_0\ : STD_LOGIC;
  signal oHs_INST_0_i_1_n_0 : STD_LOGIC;
  signal oVs_INST_0_i_1_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \oCountH_current[0]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \oCountH_current[1]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \oCountH_current[2]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \oCountH_current[3]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \oCountH_current[4]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \oCountH_current[7]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \oCountH_current[8]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \oCountH_current[9]_i_3\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \oCountV_current[0]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \oCountV_current[1]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \oCountV_current[2]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \oCountV_current[3]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \oCountV_current[4]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \oCountV_current[6]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \oCountV_current[7]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \oCountV_current[8]_i_2\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \oCountV_current[9]_i_3\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \oCountV_current[9]_i_4\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \oCountV_current[9]_i_5\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of oVs_INST_0 : label is "soft_lutpair2";
begin
  Q(9 downto 0) <= \^q\(9 downto 0);
  oCountH(9 downto 0) <= \^ocounth\(9 downto 0);
\oCountH_current[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^ocounth\(0),
      O => oCountH_next(0)
    );
\oCountH_current[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^ocounth\(0),
      I1 => \^ocounth\(1),
      O => oCountH_next(1)
    );
\oCountH_current[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \^ocounth\(1),
      I1 => \^ocounth\(0),
      I2 => \^ocounth\(2),
      O => oCountH_next(2)
    );
\oCountH_current[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \^ocounth\(2),
      I1 => \^ocounth\(0),
      I2 => \^ocounth\(1),
      I3 => \^ocounth\(3),
      O => oCountH_next(3)
    );
\oCountH_current[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \^ocounth\(3),
      I1 => \^ocounth\(1),
      I2 => \^ocounth\(0),
      I3 => \^ocounth\(2),
      I4 => \^ocounth\(4),
      O => oCountH_next(4)
    );
\oCountH_current[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => \^ocounth\(4),
      I1 => \^ocounth\(2),
      I2 => \^ocounth\(0),
      I3 => \^ocounth\(1),
      I4 => \^ocounth\(3),
      I5 => \^ocounth\(5),
      O => oCountH_next(5)
    );
\oCountH_current[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D2"
    )
        port map (
      I0 => \^ocounth\(5),
      I1 => \oCountH_current[9]_i_3_n_0\,
      I2 => \^ocounth\(6),
      O => oCountH_next(6)
    );
\oCountH_current[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DF20"
    )
        port map (
      I0 => \^ocounth\(6),
      I1 => \oCountH_current[9]_i_3_n_0\,
      I2 => \^ocounth\(5),
      I3 => \^ocounth\(7),
      O => oCountH_next(7)
    );
\oCountH_current[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F7FF0800"
    )
        port map (
      I0 => \^ocounth\(7),
      I1 => \^ocounth\(5),
      I2 => \oCountH_current[9]_i_3_n_0\,
      I3 => \^ocounth\(6),
      I4 => \^ocounth\(8),
      O => oCountH_next(8)
    );
\oCountH_current[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => \oCountH_current[9]_i_3_n_0\,
      I1 => \oCountH_current[9]_i_4_n_0\,
      I2 => iRst,
      O => \oCountH_current[9]_i_1_n_0\
    );
\oCountH_current[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F7FFFFFF08000000"
    )
        port map (
      I0 => \^ocounth\(8),
      I1 => \^ocounth\(6),
      I2 => \oCountH_current[9]_i_3_n_0\,
      I3 => \^ocounth\(5),
      I4 => \^ocounth\(7),
      I5 => \^ocounth\(9),
      O => oCountH_next(9)
    );
\oCountH_current[9]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => \^ocounth\(3),
      I1 => \^ocounth\(1),
      I2 => \^ocounth\(0),
      I3 => \^ocounth\(2),
      I4 => \^ocounth\(4),
      O => \oCountH_current[9]_i_3_n_0\
    );
\oCountH_current[9]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"01000000"
    )
        port map (
      I0 => \^ocounth\(5),
      I1 => \^ocounth\(6),
      I2 => \^ocounth\(7),
      I3 => \^ocounth\(9),
      I4 => \^ocounth\(8),
      O => \oCountH_current[9]_i_4_n_0\
    );
\oCountH_current_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => oCountH_next(0),
      Q => \^ocounth\(0),
      R => \oCountH_current[9]_i_1_n_0\
    );
\oCountH_current_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => oCountH_next(1),
      Q => \^ocounth\(1),
      R => \oCountH_current[9]_i_1_n_0\
    );
\oCountH_current_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => oCountH_next(2),
      Q => \^ocounth\(2),
      R => \oCountH_current[9]_i_1_n_0\
    );
\oCountH_current_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => oCountH_next(3),
      Q => \^ocounth\(3),
      R => \oCountH_current[9]_i_1_n_0\
    );
\oCountH_current_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => oCountH_next(4),
      Q => \^ocounth\(4),
      R => \oCountH_current[9]_i_1_n_0\
    );
\oCountH_current_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => oCountH_next(5),
      Q => \^ocounth\(5),
      R => \oCountH_current[9]_i_1_n_0\
    );
\oCountH_current_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => oCountH_next(6),
      Q => \^ocounth\(6),
      R => \oCountH_current[9]_i_1_n_0\
    );
\oCountH_current_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => oCountH_next(7),
      Q => \^ocounth\(7),
      R => \oCountH_current[9]_i_1_n_0\
    );
\oCountH_current_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => oCountH_next(8),
      Q => \^ocounth\(8),
      R => \oCountH_current[9]_i_1_n_0\
    );
\oCountH_current_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => oCountH_next(9),
      Q => \^ocounth\(9),
      R => \oCountH_current[9]_i_1_n_0\
    );
\oCountV_current[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FF00BF"
    )
        port map (
      I0 => \oCountV_current[3]_i_2_n_0\,
      I1 => \^q\(3),
      I2 => \^q\(2),
      I3 => \^q\(0),
      I4 => \^q\(1),
      O => \oCountV_current[0]_i_1_n_0\
    );
\oCountV_current[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^q\(0),
      I1 => \^q\(1),
      O => \oCountV_current[1]_i_1_n_0\
    );
\oCountV_current[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"33CCCCC4"
    )
        port map (
      I0 => \^q\(3),
      I1 => \^q\(2),
      I2 => \oCountV_current[3]_i_2_n_0\,
      I3 => \^q\(1),
      I4 => \^q\(0),
      O => \oCountV_current[2]_i_1_n_0\
    );
\oCountV_current[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66CCCCC4"
    )
        port map (
      I0 => \^q\(2),
      I1 => \^q\(3),
      I2 => \oCountV_current[3]_i_2_n_0\,
      I3 => \^q\(1),
      I4 => \^q\(0),
      O => \oCountV_current[3]_i_1_n_0\
    );
\oCountV_current[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFEFFFFFFFF"
    )
        port map (
      I0 => \^q\(5),
      I1 => \^q\(6),
      I2 => \^q\(8),
      I3 => \^q\(7),
      I4 => \^q\(4),
      I5 => \^q\(9),
      O => \oCountV_current[3]_i_2_n_0\
    );
\oCountV_current[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \^q\(2),
      I1 => \^q\(3),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => \^q\(4),
      O => \oCountV_current[4]_i_1_n_0\
    );
\oCountV_current[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => \^q\(4),
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => \^q\(3),
      I4 => \^q\(2),
      I5 => \^q\(5),
      O => \oCountV_current[5]_i_1_n_0\
    );
\oCountV_current[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF40"
    )
        port map (
      I0 => \oCountV_current[8]_i_2_n_0\,
      I1 => \^q\(4),
      I2 => \^q\(5),
      I3 => \^q\(6),
      O => \oCountV_current[6]_i_1_n_0\
    );
\oCountV_current[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF4000"
    )
        port map (
      I0 => \oCountV_current[8]_i_2_n_0\,
      I1 => \^q\(5),
      I2 => \^q\(4),
      I3 => \^q\(6),
      I4 => \^q\(7),
      O => \oCountV_current[7]_i_1_n_0\
    );
\oCountV_current[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFFFFFF40000000"
    )
        port map (
      I0 => \oCountV_current[8]_i_2_n_0\,
      I1 => \^q\(6),
      I2 => \^q\(4),
      I3 => \^q\(5),
      I4 => \^q\(7),
      I5 => \^q\(8),
      O => \oCountV_current[8]_i_1_n_0\
    );
\oCountV_current[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \^q\(1),
      I1 => \^q\(0),
      I2 => \^q\(3),
      I3 => \^q\(2),
      O => \oCountV_current[8]_i_2_n_0\
    );
\oCountV_current[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000008"
    )
        port map (
      I0 => \^ocounth\(8),
      I1 => \^ocounth\(9),
      I2 => \^ocounth\(7),
      I3 => \^ocounth\(6),
      I4 => \^ocounth\(5),
      I5 => \oCountH_current[9]_i_3_n_0\,
      O => oCountV_current
    );
\oCountV_current[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFF1000EFFC1000"
    )
        port map (
      I0 => \oCountV_current[9]_i_3_n_0\,
      I1 => \oCountV_current[9]_i_4_n_0\,
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => \^q\(9),
      I5 => \oCountV_current[9]_i_5_n_0\,
      O => \oCountV_current[9]_i_2_n_0\
    );
\oCountV_current[9]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => \^q\(7),
      I1 => \^q\(5),
      I2 => \^q\(4),
      I3 => \^q\(6),
      I4 => \^q\(8),
      O => \oCountV_current[9]_i_3_n_0\
    );
\oCountV_current[9]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \^q\(2),
      I1 => \^q\(3),
      O => \oCountV_current[9]_i_4_n_0\
    );
\oCountV_current[9]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \^q\(4),
      I1 => \^q\(7),
      I2 => \^q\(8),
      I3 => \^q\(6),
      I4 => \^q\(5),
      O => \oCountV_current[9]_i_5_n_0\
    );
\oCountV_current_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => oCountV_current,
      D => \oCountV_current[0]_i_1_n_0\,
      Q => \^q\(0),
      R => iRst
    );
\oCountV_current_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => oCountV_current,
      D => \oCountV_current[1]_i_1_n_0\,
      Q => \^q\(1),
      R => iRst
    );
\oCountV_current_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => oCountV_current,
      D => \oCountV_current[2]_i_1_n_0\,
      Q => \^q\(2),
      R => iRst
    );
\oCountV_current_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => oCountV_current,
      D => \oCountV_current[3]_i_1_n_0\,
      Q => \^q\(3),
      R => iRst
    );
\oCountV_current_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => oCountV_current,
      D => \oCountV_current[4]_i_1_n_0\,
      Q => \^q\(4),
      R => iRst
    );
\oCountV_current_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => oCountV_current,
      D => \oCountV_current[5]_i_1_n_0\,
      Q => \^q\(5),
      R => iRst
    );
\oCountV_current_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => oCountV_current,
      D => \oCountV_current[6]_i_1_n_0\,
      Q => \^q\(6),
      R => iRst
    );
\oCountV_current_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => oCountV_current,
      D => \oCountV_current[7]_i_1_n_0\,
      Q => \^q\(7),
      R => iRst
    );
\oCountV_current_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => oCountV_current,
      D => \oCountV_current[8]_i_1_n_0\,
      Q => \^q\(8),
      R => iRst
    );
\oCountV_current_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => oCountV_current,
      D => \oCountV_current[9]_i_2_n_0\,
      Q => \^q\(9),
      R => iRst
    );
oHs_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => oHs_INST_0_i_1_n_0,
      I1 => iRst,
      O => oHs
    );
oHs_INST_0_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF81FFFFFFFFFF"
    )
        port map (
      I0 => \^ocounth\(6),
      I1 => \^ocounth\(5),
      I2 => \^ocounth\(4),
      I3 => \^ocounth\(7),
      I4 => \^ocounth\(8),
      I5 => \^ocounth\(9),
      O => oHs_INST_0_i_1_n_0
    );
oVs_INST_0: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFEFFF"
    )
        port map (
      I0 => oVs_INST_0_i_1_n_0,
      I1 => \^q\(4),
      I2 => \^q\(3),
      I3 => \^q\(1),
      I4 => \^q\(2),
      O => oVs
    );
oVs_INST_0_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \^q\(9),
      I1 => iRst,
      I2 => \^q\(7),
      I3 => \^q\(8),
      I4 => \^q\(6),
      I5 => \^q\(5),
      O => oVs_INST_0_i_1_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_video_timings_0_0 is
  port (
    iClk : in STD_LOGIC;
    iRst : in STD_LOGIC;
    oCountH : out STD_LOGIC_VECTOR ( 9 downto 0 );
    oCountV : out STD_LOGIC_VECTOR ( 9 downto 0 );
    oHs : out STD_LOGIC;
    oVs : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_video_timings_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_video_timings_0_0 : entity is "design_1_video_timings_0_0,video_timings,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_video_timings_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_video_timings_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_video_timings_0_0 : entity is "video_timings,Vivado 2025.1";
end design_1_video_timings_0_0;

architecture STRUCTURE of design_1_video_timings_0_0 is
begin
inst: entity work.design_1_video_timings_0_0_video_timings
     port map (
      Q(9 downto 0) => oCountV(9 downto 0),
      iClk => iClk,
      iRst => iRst,
      oCountH(9 downto 0) => oCountH(9 downto 0),
      oHs => oHs,
      oVs => oVs
    );
end STRUCTURE;
