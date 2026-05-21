-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
-- Date        : Fri Dec  5 15:44:15 2025
-- Host        : Rain running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/chr39/Desktop/DDC-verilog/Final_assign/Final_assign.gen/sources_1/bd/design_1/ip/design_1_FSM_screen_0_0/design_1_FSM_screen_0_0_sim_netlist.vhdl
-- Design      : design_1_FSM_screen_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_FSM_screen_0_0_counter is
  port (
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    \rFSM_Current_reg[1]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \rLED_reg[3]\ : out STD_LOGIC;
    iClk : in STD_LOGIC;
    \rShapeY_reg[3]\ : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \rShapeY_reg[3]_0\ : in STD_LOGIC;
    \rShapeX_reg[3]\ : in STD_LOGIC;
    w_Rst : in STD_LOGIC;
    iRst : in STD_LOGIC;
    \rLED_reg[0]\ : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_FSM_screen_0_0_counter : entity is "counter";
end design_1_FSM_screen_0_0_counter;

architecture STRUCTURE of design_1_FSM_screen_0_0_counter is
  signal \rShapeX[9]_i_10_n_0\ : STD_LOGIC;
  signal \rShapeX[9]_i_11_n_0\ : STD_LOGIC;
  signal \rShapeX[9]_i_12_n_0\ : STD_LOGIC;
  signal \rShapeX[9]_i_13_n_0\ : STD_LOGIC;
  signal \rShapeX[9]_i_14_n_0\ : STD_LOGIC;
  signal \rShapeX[9]_i_5_n_0\ : STD_LOGIC;
  signal \rShapeX[9]_i_9_n_0\ : STD_LOGIC;
  signal \r_currentNum[0]_i_1_n_0\ : STD_LOGIC;
  signal \r_currentNum[0]_i_3_n_0\ : STD_LOGIC;
  signal \r_currentNum_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \r_currentNum_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \r_currentNum_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \r_currentNum_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \r_currentNum_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \r_currentNum_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \r_currentNum_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \r_currentNum_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \r_currentNum_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \r_currentNum_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \r_currentNum_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \r_currentNum_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \r_currentNum_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \r_currentNum_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \r_currentNum_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \r_currentNum_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \r_currentNum_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \r_currentNum_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \r_currentNum_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \r_currentNum_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \r_currentNum_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \r_currentNum_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \r_currentNum_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \r_currentNum_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \r_currentNum_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \r_currentNum_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \r_currentNum_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \r_currentNum_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \r_currentNum_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \r_currentNum_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \r_currentNum_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \r_currentNum_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \r_currentNum_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \r_currentNum_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \r_currentNum_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \r_currentNum_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \r_currentNum_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \r_currentNum_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \r_currentNum_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \r_currentNum_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \r_currentNum_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \r_currentNum_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \r_currentNum_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \r_currentNum_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \r_currentNum_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \r_currentNum_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \r_currentNum_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \r_currentNum_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \r_currentNum_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal w_cntout : STD_LOGIC_VECTOR ( 24 downto 0 );
  signal \NLW_r_currentNum_reg[24]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_r_currentNum_reg[24]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \r_currentNum_reg[0]_i_2\ : label is 11;
  attribute ADDER_THRESHOLD of \r_currentNum_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \r_currentNum_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \r_currentNum_reg[20]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \r_currentNum_reg[24]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \r_currentNum_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \r_currentNum_reg[8]_i_1\ : label is 11;
begin
\rLED[3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \rLED_reg[0]\,
      I1 => \rShapeX[9]_i_5_n_0\,
      O => \rLED_reg[3]\
    );
\rShapeX[9]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF7F"
    )
        port map (
      I0 => w_cntout(16),
      I1 => w_cntout(0),
      I2 => w_cntout(11),
      I3 => w_cntout(17),
      O => \rShapeX[9]_i_10_n_0\
    );
\rShapeX[9]_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"DF"
    )
        port map (
      I0 => w_cntout(20),
      I1 => w_cntout(10),
      I2 => w_cntout(2),
      O => \rShapeX[9]_i_11_n_0\
    );
\rShapeX[9]_i_12\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF7F"
    )
        port map (
      I0 => w_cntout(13),
      I1 => w_cntout(14),
      I2 => w_cntout(1),
      I3 => w_cntout(6),
      O => \rShapeX[9]_i_12_n_0\
    );
\rShapeX[9]_i_13\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DFFF"
    )
        port map (
      I0 => w_cntout(22),
      I1 => w_cntout(23),
      I2 => w_cntout(24),
      I3 => w_cntout(5),
      O => \rShapeX[9]_i_13_n_0\
    );
\rShapeX[9]_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF7FFFFFFFFFF"
    )
        port map (
      I0 => w_cntout(3),
      I1 => w_cntout(19),
      I2 => w_cntout(7),
      I3 => w_cntout(21),
      I4 => w_cntout(15),
      I5 => w_cntout(4),
      O => \rShapeX[9]_i_14_n_0\
    );
\rShapeX[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000044444454"
    )
        port map (
      I0 => \rShapeY_reg[3]\,
      I1 => \rShapeY_reg[3]_0\,
      I2 => \rShapeX[9]_i_5_n_0\,
      I3 => Q(0),
      I4 => Q(1),
      I5 => \rShapeX_reg[3]\,
      O => \rFSM_Current_reg[1]\(0)
    );
\rShapeX[9]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => \rShapeX[9]_i_9_n_0\,
      I1 => \rShapeX[9]_i_10_n_0\,
      I2 => \rShapeX[9]_i_11_n_0\,
      I3 => \rShapeX[9]_i_12_n_0\,
      I4 => \rShapeX[9]_i_13_n_0\,
      I5 => \rShapeX[9]_i_14_n_0\,
      O => \rShapeX[9]_i_5_n_0\
    );
\rShapeX[9]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFF7"
    )
        port map (
      I0 => w_cntout(18),
      I1 => w_cntout(12),
      I2 => w_cntout(9),
      I3 => w_cntout(8),
      O => \rShapeX[9]_i_9_n_0\
    );
\rShapeY[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAABAAA"
    )
        port map (
      I0 => \rShapeY_reg[3]\,
      I1 => Q(1),
      I2 => Q(0),
      I3 => \rShapeX[9]_i_5_n_0\,
      I4 => \rShapeY_reg[3]_0\,
      O => E(0)
    );
\r_currentNum[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \rShapeX[9]_i_5_n_0\,
      I1 => w_Rst,
      I2 => iRst,
      O => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum[0]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => w_cntout(0),
      O => \r_currentNum[0]_i_3_n_0\
    );
\r_currentNum_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[0]_i_2_n_7\,
      Q => w_cntout(0),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \r_currentNum_reg[0]_i_2_n_0\,
      CO(2) => \r_currentNum_reg[0]_i_2_n_1\,
      CO(1) => \r_currentNum_reg[0]_i_2_n_2\,
      CO(0) => \r_currentNum_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \r_currentNum_reg[0]_i_2_n_4\,
      O(2) => \r_currentNum_reg[0]_i_2_n_5\,
      O(1) => \r_currentNum_reg[0]_i_2_n_6\,
      O(0) => \r_currentNum_reg[0]_i_2_n_7\,
      S(3 downto 1) => w_cntout(3 downto 1),
      S(0) => \r_currentNum[0]_i_3_n_0\
    );
\r_currentNum_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[8]_i_1_n_5\,
      Q => w_cntout(10),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[8]_i_1_n_4\,
      Q => w_cntout(11),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[12]_i_1_n_7\,
      Q => w_cntout(12),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \r_currentNum_reg[8]_i_1_n_0\,
      CO(3) => \r_currentNum_reg[12]_i_1_n_0\,
      CO(2) => \r_currentNum_reg[12]_i_1_n_1\,
      CO(1) => \r_currentNum_reg[12]_i_1_n_2\,
      CO(0) => \r_currentNum_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \r_currentNum_reg[12]_i_1_n_4\,
      O(2) => \r_currentNum_reg[12]_i_1_n_5\,
      O(1) => \r_currentNum_reg[12]_i_1_n_6\,
      O(0) => \r_currentNum_reg[12]_i_1_n_7\,
      S(3 downto 0) => w_cntout(15 downto 12)
    );
\r_currentNum_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[12]_i_1_n_6\,
      Q => w_cntout(13),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[12]_i_1_n_5\,
      Q => w_cntout(14),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[12]_i_1_n_4\,
      Q => w_cntout(15),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[16]_i_1_n_7\,
      Q => w_cntout(16),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \r_currentNum_reg[12]_i_1_n_0\,
      CO(3) => \r_currentNum_reg[16]_i_1_n_0\,
      CO(2) => \r_currentNum_reg[16]_i_1_n_1\,
      CO(1) => \r_currentNum_reg[16]_i_1_n_2\,
      CO(0) => \r_currentNum_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \r_currentNum_reg[16]_i_1_n_4\,
      O(2) => \r_currentNum_reg[16]_i_1_n_5\,
      O(1) => \r_currentNum_reg[16]_i_1_n_6\,
      O(0) => \r_currentNum_reg[16]_i_1_n_7\,
      S(3 downto 0) => w_cntout(19 downto 16)
    );
\r_currentNum_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[16]_i_1_n_6\,
      Q => w_cntout(17),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[16]_i_1_n_5\,
      Q => w_cntout(18),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[16]_i_1_n_4\,
      Q => w_cntout(19),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[0]_i_2_n_6\,
      Q => w_cntout(1),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[20]_i_1_n_7\,
      Q => w_cntout(20),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \r_currentNum_reg[16]_i_1_n_0\,
      CO(3) => \r_currentNum_reg[20]_i_1_n_0\,
      CO(2) => \r_currentNum_reg[20]_i_1_n_1\,
      CO(1) => \r_currentNum_reg[20]_i_1_n_2\,
      CO(0) => \r_currentNum_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \r_currentNum_reg[20]_i_1_n_4\,
      O(2) => \r_currentNum_reg[20]_i_1_n_5\,
      O(1) => \r_currentNum_reg[20]_i_1_n_6\,
      O(0) => \r_currentNum_reg[20]_i_1_n_7\,
      S(3 downto 0) => w_cntout(23 downto 20)
    );
\r_currentNum_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[20]_i_1_n_6\,
      Q => w_cntout(21),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[20]_i_1_n_5\,
      Q => w_cntout(22),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[20]_i_1_n_4\,
      Q => w_cntout(23),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[24]_i_1_n_7\,
      Q => w_cntout(24),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \r_currentNum_reg[20]_i_1_n_0\,
      CO(3 downto 0) => \NLW_r_currentNum_reg[24]_i_1_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_r_currentNum_reg[24]_i_1_O_UNCONNECTED\(3 downto 1),
      O(0) => \r_currentNum_reg[24]_i_1_n_7\,
      S(3 downto 1) => B"000",
      S(0) => w_cntout(24)
    );
\r_currentNum_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[0]_i_2_n_5\,
      Q => w_cntout(2),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[0]_i_2_n_4\,
      Q => w_cntout(3),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[4]_i_1_n_7\,
      Q => w_cntout(4),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \r_currentNum_reg[0]_i_2_n_0\,
      CO(3) => \r_currentNum_reg[4]_i_1_n_0\,
      CO(2) => \r_currentNum_reg[4]_i_1_n_1\,
      CO(1) => \r_currentNum_reg[4]_i_1_n_2\,
      CO(0) => \r_currentNum_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \r_currentNum_reg[4]_i_1_n_4\,
      O(2) => \r_currentNum_reg[4]_i_1_n_5\,
      O(1) => \r_currentNum_reg[4]_i_1_n_6\,
      O(0) => \r_currentNum_reg[4]_i_1_n_7\,
      S(3 downto 0) => w_cntout(7 downto 4)
    );
\r_currentNum_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[4]_i_1_n_6\,
      Q => w_cntout(5),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[4]_i_1_n_5\,
      Q => w_cntout(6),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[4]_i_1_n_4\,
      Q => w_cntout(7),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[8]_i_1_n_7\,
      Q => w_cntout(8),
      R => \r_currentNum[0]_i_1_n_0\
    );
\r_currentNum_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \r_currentNum_reg[4]_i_1_n_0\,
      CO(3) => \r_currentNum_reg[8]_i_1_n_0\,
      CO(2) => \r_currentNum_reg[8]_i_1_n_1\,
      CO(1) => \r_currentNum_reg[8]_i_1_n_2\,
      CO(0) => \r_currentNum_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \r_currentNum_reg[8]_i_1_n_4\,
      O(2) => \r_currentNum_reg[8]_i_1_n_5\,
      O(1) => \r_currentNum_reg[8]_i_1_n_6\,
      O(0) => \r_currentNum_reg[8]_i_1_n_7\,
      S(3 downto 0) => w_cntout(11 downto 8)
    );
\r_currentNum_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \r_currentNum_reg[8]_i_1_n_6\,
      Q => w_cntout(9),
      R => \r_currentNum[0]_i_1_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_FSM_screen_0_0_FSM_screen is
  port (
    Q : out STD_LOGIC_VECTOR ( 2 downto 0 );
    \rShapeX_reg[9]_0\ : out STD_LOGIC_VECTOR ( 6 downto 0 );
    \rShapeY_reg[8]_0\ : out STD_LOGIC_VECTOR ( 5 downto 0 );
    oLEDUp : out STD_LOGIC;
    oLEDDown : out STD_LOGIC;
    oLEDLeft : out STD_LOGIC;
    oLEDRight : out STD_LOGIC;
    FSM_last : out STD_LOGIC_VECTOR ( 2 downto 0 );
    iPushDown : in STD_LOGIC;
    iPushUp : in STD_LOGIC;
    iPushRight : in STD_LOGIC;
    iClk : in STD_LOGIC;
    iRst : in STD_LOGIC;
    i_Rst : in STD_LOGIC;
    iPushLeft : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_FSM_screen_0_0_FSM_screen : entity is "FSM_screen";
end design_1_FSM_screen_0_0_FSM_screen;

architecture STRUCTURE of design_1_FSM_screen_0_0_FSM_screen is
  signal \^q\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal cinst_n_0 : STD_LOGIC;
  signal cinst_n_1 : STD_LOGIC;
  signal cinst_n_2 : STD_LOGIC;
  signal \^oleddown\ : STD_LOGIC;
  signal \^oledleft\ : STD_LOGIC;
  signal \^oledright\ : STD_LOGIC;
  signal \^oledup\ : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 9 downto 3 );
  signal rFSM_Current0 : STD_LOGIC;
  signal \rFSM_Current[0]_i_1_n_0\ : STD_LOGIC;
  signal \rFSM_Current[0]_i_2_n_0\ : STD_LOGIC;
  signal \rFSM_Current[0]_i_3_n_0\ : STD_LOGIC;
  signal \rFSM_Current[0]_i_4_n_0\ : STD_LOGIC;
  signal \rFSM_Current[1]_i_1_n_0\ : STD_LOGIC;
  signal \rFSM_Current[1]_i_2_n_0\ : STD_LOGIC;
  signal \rFSM_Current[1]_i_3_n_0\ : STD_LOGIC;
  signal \rFSM_Current[1]_i_4_n_0\ : STD_LOGIC;
  signal \rFSM_Current[2]_i_1_n_0\ : STD_LOGIC;
  signal \rFSM_Current[2]_i_2_n_0\ : STD_LOGIC;
  signal rLED : STD_LOGIC;
  signal \rLED[0]_i_1_n_0\ : STD_LOGIC;
  signal \rLED[0]_i_2_n_0\ : STD_LOGIC;
  signal \rLED[1]_i_1_n_0\ : STD_LOGIC;
  signal \rLED[1]_i_2_n_0\ : STD_LOGIC;
  signal \rLED[1]_i_3_n_0\ : STD_LOGIC;
  signal \rLED[2]_i_1_n_0\ : STD_LOGIC;
  signal \rLED[2]_i_2_n_0\ : STD_LOGIC;
  signal \rLED[3]_i_2_n_0\ : STD_LOGIC;
  signal \rLED[3]_i_3_n_0\ : STD_LOGIC;
  signal \rLED[3]_i_5_n_0\ : STD_LOGIC;
  signal \rLED[3]_i_6_n_0\ : STD_LOGIC;
  signal \rLED[3]_i_7_n_0\ : STD_LOGIC;
  signal \rLED[3]_i_8_n_0\ : STD_LOGIC;
  signal \rShapeX[7]_i_2_n_0\ : STD_LOGIC;
  signal \rShapeX[7]_i_3_n_0\ : STD_LOGIC;
  signal \rShapeX[7]_i_4_n_0\ : STD_LOGIC;
  signal \rShapeX[8]_i_2_n_0\ : STD_LOGIC;
  signal \rShapeX[8]_i_3_n_0\ : STD_LOGIC;
  signal \rShapeX[8]_i_4_n_0\ : STD_LOGIC;
  signal \rShapeX[8]_i_5_n_0\ : STD_LOGIC;
  signal \rShapeX[9]_i_15_n_0\ : STD_LOGIC;
  signal \rShapeX[9]_i_4_n_0\ : STD_LOGIC;
  signal \rShapeX[9]_i_6_n_0\ : STD_LOGIC;
  signal \rShapeX[9]_i_7_n_0\ : STD_LOGIC;
  signal \rShapeX[9]_i_8_n_0\ : STD_LOGIC;
  signal \^rshapex_reg[9]_0\ : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal \rShapeY[3]_i_1_n_0\ : STD_LOGIC;
  signal \rShapeY[4]_i_1_n_0\ : STD_LOGIC;
  signal \rShapeY[5]_i_1_n_0\ : STD_LOGIC;
  signal \rShapeY[5]_i_2_n_0\ : STD_LOGIC;
  signal \rShapeY[5]_i_3_n_0\ : STD_LOGIC;
  signal \rShapeY[6]_i_1_n_0\ : STD_LOGIC;
  signal \rShapeY[6]_i_2_n_0\ : STD_LOGIC;
  signal \rShapeY[7]_i_1_n_0\ : STD_LOGIC;
  signal \rShapeY[7]_i_2_n_0\ : STD_LOGIC;
  signal \rShapeY[8]_i_2_n_0\ : STD_LOGIC;
  signal \rShapeY[8]_i_3_n_0\ : STD_LOGIC;
  signal \rShapeY[8]_i_4_n_0\ : STD_LOGIC;
  signal \^rshapey_reg[8]_0\ : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal w_Rst : STD_LOGIC;
  signal w_Rst_i_1_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \rFSM_Current[0]_i_3\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \rFSM_Current[0]_i_4\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \rFSM_Current[1]_i_2\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \rFSM_Current[1]_i_3\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \rFSM_Current[1]_i_4\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \rFSM_Current[2]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \rLED[0]_i_2\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \rLED[1]_i_2\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \rLED[1]_i_3\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \rLED[2]_i_2\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \rLED[3]_i_3\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \rLED[3]_i_5\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \rLED[3]_i_6\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \rShapeX[3]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \rShapeX[4]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \rShapeX[7]_i_2\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \rShapeX[7]_i_3\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \rShapeX[7]_i_4\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \rShapeX[8]_i_4\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \rShapeX[8]_i_5\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \rShapeX[9]_i_15\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \rShapeX[9]_i_7\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \rShapeX[9]_i_8\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \rShapeY[3]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \rShapeY[6]_i_2\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \rShapeY[7]_i_2\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \rShapeY[8]_i_3\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \rShapeY[8]_i_4\ : label is "soft_lutpair11";
begin
  Q(2 downto 0) <= \^q\(2 downto 0);
  oLEDDown <= \^oleddown\;
  oLEDLeft <= \^oledleft\;
  oLEDRight <= \^oledright\;
  oLEDUp <= \^oledup\;
  \rShapeX_reg[9]_0\(6 downto 0) <= \^rshapex_reg[9]_0\(6 downto 0);
  \rShapeY_reg[8]_0\(5 downto 0) <= \^rshapey_reg[8]_0\(5 downto 0);
cinst: entity work.design_1_FSM_screen_0_0_counter
     port map (
      E(0) => cinst_n_0,
      Q(1 downto 0) => \^q\(2 downto 1),
      iClk => iClk,
      iRst => iRst,
      \rFSM_Current_reg[1]\(0) => cinst_n_1,
      \rLED_reg[0]\ => \rLED[3]_i_8_n_0\,
      \rLED_reg[3]\ => cinst_n_2,
      \rShapeX_reg[3]\ => \rFSM_Current[2]_i_1_n_0\,
      \rShapeY_reg[3]\ => \rShapeX[9]_i_4_n_0\,
      \rShapeY_reg[3]_0\ => \rLED[3]_i_3_n_0\,
      w_Rst => w_Rst
    );
\rFSM_Current[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DFD0DFD0FFDFFFD"
    )
        port map (
      I0 => \rFSM_Current[0]_i_2_n_0\,
      I1 => \rFSM_Current[0]_i_3_n_0\,
      I2 => \^q\(2),
      I3 => \rFSM_Current[2]_i_2_n_0\,
      I4 => iPushRight,
      I5 => \rFSM_Current[0]_i_4_n_0\,
      O => \rFSM_Current[0]_i_1_n_0\
    );
\rFSM_Current[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5FFF5FFF55DD55FF"
    )
        port map (
      I0 => \^q\(1),
      I1 => iPushDown,
      I2 => iPushUp,
      I3 => \^q\(0),
      I4 => iPushLeft,
      I5 => iPushRight,
      O => \rFSM_Current[0]_i_2_n_0\
    );
\rFSM_Current[0]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000010"
    )
        port map (
      I0 => \^q\(1),
      I1 => iPushDown,
      I2 => iPushUp,
      I3 => iPushRight,
      I4 => \^q\(0),
      O => \rFSM_Current[0]_i_3_n_0\
    );
\rFSM_Current[0]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => iPushDown,
      I1 => iPushLeft,
      O => \rFSM_Current[0]_i_4_n_0\
    );
\rFSM_Current[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0050005003530053"
    )
        port map (
      I0 => \rFSM_Current[1]_i_2_n_0\,
      I1 => \rFSM_Current[1]_i_3_n_0\,
      I2 => \^q\(1),
      I3 => \^q\(2),
      I4 => \^q\(0),
      I5 => \rFSM_Current[1]_i_4_n_0\,
      O => \rFSM_Current[1]_i_1_n_0\
    );
\rFSM_Current[1]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"545400FC"
    )
        port map (
      I0 => iPushUp,
      I1 => iPushRight,
      I2 => iPushLeft,
      I3 => iPushDown,
      I4 => \^q\(0),
      O => \rFSM_Current[1]_i_2_n_0\
    );
\rFSM_Current[1]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FAFAFFB8"
    )
        port map (
      I0 => iPushLeft,
      I1 => \^q\(0),
      I2 => iPushRight,
      I3 => \^q\(1),
      I4 => \^q\(2),
      O => \rFSM_Current[1]_i_3_n_0\
    );
\rFSM_Current[1]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => iPushDown,
      I1 => iPushUp,
      O => \rFSM_Current[1]_i_4_n_0\
    );
\rFSM_Current[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"222222222222222A"
    )
        port map (
      I0 => \^q\(2),
      I1 => \rFSM_Current[2]_i_2_n_0\,
      I2 => iPushLeft,
      I3 => iPushRight,
      I4 => iPushUp,
      I5 => iPushDown,
      O => \rFSM_Current[2]_i_1_n_0\
    );
\rFSM_Current[2]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^q\(0),
      I1 => \^q\(1),
      O => \rFSM_Current[2]_i_2_n_0\
    );
\rFSM_Current_reg[0]\: unisim.vcomponents.FDSE
     port map (
      C => iClk,
      CE => '1',
      D => \rFSM_Current[0]_i_1_n_0\,
      Q => \^q\(0),
      S => rFSM_Current0
    );
\rFSM_Current_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \rFSM_Current[1]_i_1_n_0\,
      Q => \^q\(1),
      R => rFSM_Current0
    );
\rFSM_Current_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => iClk,
      CE => '1',
      D => \rFSM_Current[2]_i_1_n_0\,
      Q => \^q\(2),
      S => rFSM_Current0
    );
\rFSM_Last_reg[0]\: unisim.vcomponents.FDSE
     port map (
      C => iClk,
      CE => '1',
      D => \^q\(0),
      Q => FSM_last(0),
      S => rFSM_Current0
    );
\rFSM_Last_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \^q\(1),
      Q => FSM_last(1),
      R => rFSM_Current0
    );
\rFSM_Last_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => iClk,
      CE => '1',
      D => \^q\(2),
      Q => FSM_last(2),
      S => rFSM_Current0
    );
\rLED[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EEEEF4FFEEEE0400"
    )
        port map (
      I0 => \rLED[3]_i_3_n_0\,
      I1 => cinst_n_2,
      I2 => \^q\(0),
      I3 => \rLED[1]_i_2_n_0\,
      I4 => \rLED[0]_i_2_n_0\,
      I5 => \^oledright\,
      O => \rLED[0]_i_1_n_0\
    );
\rLED[0]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \rFSM_Current[0]_i_1_n_0\,
      I1 => \rFSM_Current[2]_i_1_n_0\,
      I2 => \rFSM_Current[1]_i_1_n_0\,
      O => \rLED[0]_i_2_n_0\
    );
\rLED[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EEEE4FFFEEEE4000"
    )
        port map (
      I0 => \rLED[3]_i_3_n_0\,
      I1 => cinst_n_2,
      I2 => \^q\(0),
      I3 => \rLED[1]_i_2_n_0\,
      I4 => \rLED[1]_i_3_n_0\,
      I5 => \^oledleft\,
      O => \rLED[1]_i_1_n_0\
    );
\rLED[1]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(1),
      I1 => \^q\(2),
      O => \rLED[1]_i_2_n_0\
    );
\rLED[1]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => \rFSM_Current[0]_i_1_n_0\,
      I1 => \rFSM_Current[2]_i_1_n_0\,
      I2 => \rFSM_Current[1]_i_1_n_0\,
      O => \rLED[1]_i_3_n_0\
    );
\rLED[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EEEEF4FFEEEE0400"
    )
        port map (
      I0 => \rLED[3]_i_3_n_0\,
      I1 => cinst_n_2,
      I2 => \^q\(0),
      I3 => \rLED[3]_i_5_n_0\,
      I4 => \rLED[2]_i_2_n_0\,
      I5 => \^oleddown\,
      O => \rLED[2]_i_1_n_0\
    );
\rLED[2]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \rFSM_Current[1]_i_1_n_0\,
      I1 => \rFSM_Current[0]_i_1_n_0\,
      O => \rLED[2]_i_2_n_0\
    );
\rLED[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => iRst,
      I1 => i_Rst,
      I2 => \rFSM_Current[2]_i_1_n_0\,
      O => rLED
    );
\rLED[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EEEE4FFFEEEE4000"
    )
        port map (
      I0 => \rLED[3]_i_3_n_0\,
      I1 => cinst_n_2,
      I2 => \^q\(0),
      I3 => \rLED[3]_i_5_n_0\,
      I4 => \rLED[3]_i_6_n_0\,
      I5 => \^oledup\,
      O => \rLED[3]_i_2_n_0\
    );
\rLED[3]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AEFFFFAE"
    )
        port map (
      I0 => \rLED[3]_i_7_n_0\,
      I1 => \^q\(1),
      I2 => \rFSM_Current[1]_i_1_n_0\,
      I3 => \rFSM_Current[0]_i_1_n_0\,
      I4 => \^q\(0),
      O => \rLED[3]_i_3_n_0\
    );
\rLED[3]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^q\(1),
      I1 => \^q\(2),
      O => \rLED[3]_i_5_n_0\
    );
\rLED[3]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \rFSM_Current[1]_i_1_n_0\,
      I1 => \rFSM_Current[0]_i_1_n_0\,
      O => \rLED[3]_i_6_n_0\
    );
\rLED[3]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2020200020302131"
    )
        port map (
      I0 => \^q\(2),
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => iPushLeft,
      I4 => iPushRight,
      I5 => \rFSM_Current[1]_i_4_n_0\,
      O => \rLED[3]_i_7_n_0\
    );
\rLED[3]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^oledup\,
      I1 => \^oleddown\,
      I2 => \^q\(1),
      I3 => \^oledleft\,
      I4 => \^q\(0),
      I5 => \^oledright\,
      O => \rLED[3]_i_8_n_0\
    );
\rLED_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \rLED[0]_i_1_n_0\,
      Q => \^oledright\,
      R => rLED
    );
\rLED_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \rLED[1]_i_1_n_0\,
      Q => \^oledleft\,
      R => rLED
    );
\rLED_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \rLED[2]_i_1_n_0\,
      Q => \^oleddown\,
      R => rLED
    );
\rLED_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => '1',
      D => \rLED[3]_i_2_n_0\,
      Q => \^oledup\,
      R => rLED
    );
\rShapeX[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8C8F"
    )
        port map (
      I0 => \rShapeX[7]_i_3_n_0\,
      I1 => \rFSM_Current[0]_i_1_n_0\,
      I2 => \^rshapex_reg[9]_0\(0),
      I3 => \rShapeX[9]_i_8_n_0\,
      O => p_1_in(3)
    );
\rShapeX[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CC8B8BCC"
    )
        port map (
      I0 => \rShapeX[7]_i_3_n_0\,
      I1 => \rFSM_Current[0]_i_1_n_0\,
      I2 => \rShapeX[9]_i_8_n_0\,
      I3 => \^rshapex_reg[9]_0\(1),
      I4 => \^rshapex_reg[9]_0\(0),
      O => p_1_in(4)
    );
\rShapeX[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0404044034070743"
    )
        port map (
      I0 => \rShapeX[7]_i_3_n_0\,
      I1 => \rFSM_Current[0]_i_1_n_0\,
      I2 => \^rshapex_reg[9]_0\(2),
      I3 => \^rshapex_reg[9]_0\(1),
      I4 => \^rshapex_reg[9]_0\(0),
      I5 => \rShapeX[9]_i_8_n_0\,
      O => p_1_in(5)
    );
\rShapeX[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8880222A8991766E"
    )
        port map (
      I0 => \rFSM_Current[0]_i_1_n_0\,
      I1 => \^rshapex_reg[9]_0\(2),
      I2 => \^rshapex_reg[9]_0\(1),
      I3 => \^rshapex_reg[9]_0\(0),
      I4 => \^rshapex_reg[9]_0\(3),
      I5 => \rShapeX[9]_i_8_n_0\,
      O => p_1_in(6)
    );
\rShapeX[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"202010102F20101F"
    )
        port map (
      I0 => \rShapeX[7]_i_2_n_0\,
      I1 => \rShapeX[7]_i_3_n_0\,
      I2 => \rFSM_Current[0]_i_1_n_0\,
      I3 => \rShapeX[7]_i_4_n_0\,
      I4 => \^rshapex_reg[9]_0\(4),
      I5 => \rShapeX[9]_i_8_n_0\,
      O => p_1_in(7)
    );
\rShapeX[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEAA"
    )
        port map (
      I0 => \^rshapex_reg[9]_0\(3),
      I1 => \^rshapex_reg[9]_0\(0),
      I2 => \^rshapex_reg[9]_0\(1),
      I3 => \^rshapex_reg[9]_0\(2),
      O => \rShapeX[7]_i_2_n_0\
    );
\rShapeX[7]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => \^rshapex_reg[9]_0\(6),
      I1 => \rShapeX[8]_i_5_n_0\,
      I2 => \^rshapex_reg[9]_0\(3),
      I3 => \^rshapex_reg[9]_0\(4),
      I4 => \^rshapex_reg[9]_0\(5),
      O => \rShapeX[7]_i_3_n_0\
    );
\rShapeX[7]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"07FF"
    )
        port map (
      I0 => \^rshapex_reg[9]_0\(0),
      I1 => \^rshapex_reg[9]_0\(1),
      I2 => \^rshapex_reg[9]_0\(2),
      I3 => \^rshapex_reg[9]_0\(3),
      O => \rShapeX[7]_i_4_n_0\
    );
\rShapeX[8]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000001EF0F0F0"
    )
        port map (
      I0 => \rShapeX[8]_i_4_n_0\,
      I1 => \^rshapex_reg[9]_0\(2),
      I2 => \^rshapex_reg[9]_0\(5),
      I3 => \^rshapex_reg[9]_0\(4),
      I4 => \^rshapex_reg[9]_0\(3),
      I5 => \^rshapex_reg[9]_0\(6),
      O => \rShapeX[8]_i_2_n_0\
    );
\rShapeX[8]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAA9AAA8"
    )
        port map (
      I0 => \^rshapex_reg[9]_0\(5),
      I1 => \^rshapex_reg[9]_0\(4),
      I2 => \^rshapex_reg[9]_0\(3),
      I3 => \rShapeX[8]_i_5_n_0\,
      I4 => \^rshapex_reg[9]_0\(6),
      O => \rShapeX[8]_i_3_n_0\
    );
\rShapeX[8]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^rshapex_reg[9]_0\(0),
      I1 => \^rshapex_reg[9]_0\(1),
      O => \rShapeX[8]_i_4_n_0\
    );
\rShapeX[8]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => \^rshapex_reg[9]_0\(2),
      I1 => \^rshapex_reg[9]_0\(1),
      I2 => \^rshapex_reg[9]_0\(0),
      O => \rShapeX[8]_i_5_n_0\
    );
\rShapeX[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => i_Rst,
      I1 => iRst,
      O => rFSM_Current0
    );
\rShapeX[9]_i_15\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \^rshapex_reg[9]_0\(3),
      I1 => \^rshapex_reg[9]_0\(4),
      I2 => \^rshapex_reg[9]_0\(5),
      O => \rShapeX[9]_i_15_n_0\
    );
\rShapeX[9]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"888844448BBB7444"
    )
        port map (
      I0 => \rShapeX[9]_i_6_n_0\,
      I1 => \rFSM_Current[0]_i_1_n_0\,
      I2 => \rShapeX[9]_i_7_n_0\,
      I3 => \^rshapex_reg[9]_0\(5),
      I4 => \^rshapex_reg[9]_0\(6),
      I5 => \rShapeX[9]_i_8_n_0\,
      O => p_1_in(9)
    );
\rShapeX[9]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000101050001"
    )
        port map (
      I0 => \rFSM_Current[1]_i_4_n_0\,
      I1 => \^q\(2),
      I2 => \^q\(1),
      I3 => iPushRight,
      I4 => \^q\(0),
      I5 => iPushLeft,
      O => \rShapeX[9]_i_4_n_0\
    );
\rShapeX[9]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFEFEFEFEFE"
    )
        port map (
      I0 => \^rshapex_reg[9]_0\(5),
      I1 => \^rshapex_reg[9]_0\(4),
      I2 => \^rshapex_reg[9]_0\(3),
      I3 => \^rshapex_reg[9]_0\(0),
      I4 => \^rshapex_reg[9]_0\(1),
      I5 => \^rshapex_reg[9]_0\(2),
      O => \rShapeX[9]_i_6_n_0\
    );
\rShapeX[9]_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88808080"
    )
        port map (
      I0 => \^rshapex_reg[9]_0\(4),
      I1 => \^rshapex_reg[9]_0\(3),
      I2 => \^rshapex_reg[9]_0\(2),
      I3 => \^rshapex_reg[9]_0\(1),
      I4 => \^rshapex_reg[9]_0\(0),
      O => \rShapeX[9]_i_7_n_0\
    );
\rShapeX[9]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A8888888"
    )
        port map (
      I0 => \^rshapex_reg[9]_0\(6),
      I1 => \rShapeX[9]_i_15_n_0\,
      I2 => \^rshapex_reg[9]_0\(2),
      I3 => \^rshapex_reg[9]_0\(1),
      I4 => \^rshapex_reg[9]_0\(0),
      O => \rShapeX[9]_i_8_n_0\
    );
\rShapeX_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => cinst_n_1,
      D => p_1_in(3),
      Q => \^rshapex_reg[9]_0\(0),
      R => rFSM_Current0
    );
\rShapeX_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => cinst_n_1,
      D => p_1_in(4),
      Q => \^rshapex_reg[9]_0\(1),
      R => rFSM_Current0
    );
\rShapeX_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => cinst_n_1,
      D => p_1_in(5),
      Q => \^rshapex_reg[9]_0\(2),
      R => rFSM_Current0
    );
\rShapeX_reg[6]\: unisim.vcomponents.FDSE
     port map (
      C => iClk,
      CE => cinst_n_1,
      D => p_1_in(6),
      Q => \^rshapex_reg[9]_0\(3),
      S => rFSM_Current0
    );
\rShapeX_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => cinst_n_1,
      D => p_1_in(7),
      Q => \^rshapex_reg[9]_0\(4),
      R => rFSM_Current0
    );
\rShapeX_reg[8]\: unisim.vcomponents.FDSE
     port map (
      C => iClk,
      CE => cinst_n_1,
      D => p_1_in(8),
      Q => \^rshapex_reg[9]_0\(5),
      S => rFSM_Current0
    );
\rShapeX_reg[8]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \rShapeX[8]_i_2_n_0\,
      I1 => \rShapeX[8]_i_3_n_0\,
      O => p_1_in(8),
      S => \rFSM_Current[0]_i_1_n_0\
    );
\rShapeX_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => cinst_n_1,
      D => p_1_in(9),
      Q => \^rshapex_reg[9]_0\(6),
      R => rFSM_Current0
    );
\rShapeY[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44CF"
    )
        port map (
      I0 => \rShapeY[5]_i_2_n_0\,
      I1 => \rFSM_Current[0]_i_1_n_0\,
      I2 => \rShapeY[5]_i_3_n_0\,
      I3 => \^rshapey_reg[8]_0\(0),
      O => \rShapeY[3]_i_1_n_0\
    );
\rShapeY[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CC4747CC"
    )
        port map (
      I0 => \rShapeY[5]_i_2_n_0\,
      I1 => \rFSM_Current[0]_i_1_n_0\,
      I2 => \rShapeY[5]_i_3_n_0\,
      I3 => \^rshapey_reg[8]_0\(1),
      I4 => \^rshapey_reg[8]_0\(0),
      O => \rShapeY[4]_i_1_n_0\
    );
\rShapeY[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"474444CCCCCFCF47"
    )
        port map (
      I0 => \rShapeY[5]_i_2_n_0\,
      I1 => \rFSM_Current[0]_i_1_n_0\,
      I2 => \rShapeY[5]_i_3_n_0\,
      I3 => \^rshapey_reg[8]_0\(0),
      I4 => \^rshapey_reg[8]_0\(1),
      I5 => \^rshapey_reg[8]_0\(2),
      O => \rShapeY[5]_i_1_n_0\
    );
\rShapeY[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFEEEEE"
    )
        port map (
      I0 => \^rshapey_reg[8]_0\(5),
      I1 => \^rshapey_reg[8]_0\(3),
      I2 => \^rshapey_reg[8]_0\(0),
      I3 => \^rshapey_reg[8]_0\(1),
      I4 => \^rshapey_reg[8]_0\(2),
      I5 => \^rshapey_reg[8]_0\(4),
      O => \rShapeY[5]_i_2_n_0\
    );
\rShapeY[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8888888088808880"
    )
        port map (
      I0 => \^rshapey_reg[8]_0\(4),
      I1 => \^rshapey_reg[8]_0\(5),
      I2 => \^rshapey_reg[8]_0\(3),
      I3 => \^rshapey_reg[8]_0\(2),
      I4 => \^rshapey_reg[8]_0\(1),
      I5 => \^rshapey_reg[8]_0\(0),
      O => \rShapeY[5]_i_3_n_0\
    );
\rShapeY[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8BBB888844404773"
    )
        port map (
      I0 => \rShapeY[6]_i_2_n_0\,
      I1 => \rFSM_Current[0]_i_1_n_0\,
      I2 => \^rshapey_reg[8]_0\(5),
      I3 => \^rshapey_reg[8]_0\(4),
      I4 => \rShapeY[8]_i_4_n_0\,
      I5 => \^rshapey_reg[8]_0\(3),
      O => \rShapeY[6]_i_1_n_0\
    );
\rShapeY[6]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => \^rshapey_reg[8]_0\(2),
      I1 => \^rshapey_reg[8]_0\(1),
      I2 => \^rshapey_reg[8]_0\(0),
      O => \rShapeY[6]_i_2_n_0\
    );
\rShapeY[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8B88BB8B44774444"
    )
        port map (
      I0 => \rShapeY[7]_i_2_n_0\,
      I1 => \rFSM_Current[0]_i_1_n_0\,
      I2 => \^rshapey_reg[8]_0\(5),
      I3 => \rShapeY[8]_i_4_n_0\,
      I4 => \^rshapey_reg[8]_0\(3),
      I5 => \^rshapey_reg[8]_0\(4),
      O => \rShapeY[7]_i_1_n_0\
    );
\rShapeY[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEAA"
    )
        port map (
      I0 => \^rshapey_reg[8]_0\(3),
      I1 => \^rshapey_reg[8]_0\(0),
      I2 => \^rshapey_reg[8]_0\(1),
      I3 => \^rshapey_reg[8]_0\(2),
      O => \rShapeY[7]_i_2_n_0\
    );
\rShapeY[8]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8BBB8B8B44447444"
    )
        port map (
      I0 => \rShapeY[8]_i_3_n_0\,
      I1 => \rFSM_Current[0]_i_1_n_0\,
      I2 => \^rshapey_reg[8]_0\(4),
      I3 => \^rshapey_reg[8]_0\(3),
      I4 => \rShapeY[8]_i_4_n_0\,
      I5 => \^rshapey_reg[8]_0\(5),
      O => \rShapeY[8]_i_2_n_0\
    );
\rShapeY[8]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFEEEA"
    )
        port map (
      I0 => \^rshapey_reg[8]_0\(4),
      I1 => \^rshapey_reg[8]_0\(2),
      I2 => \^rshapey_reg[8]_0\(1),
      I3 => \^rshapey_reg[8]_0\(0),
      I4 => \^rshapey_reg[8]_0\(3),
      O => \rShapeY[8]_i_3_n_0\
    );
\rShapeY[8]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"15"
    )
        port map (
      I0 => \^rshapey_reg[8]_0\(2),
      I1 => \^rshapey_reg[8]_0\(1),
      I2 => \^rshapey_reg[8]_0\(0),
      O => \rShapeY[8]_i_4_n_0\
    );
\rShapeY_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => cinst_n_0,
      D => \rShapeY[3]_i_1_n_0\,
      Q => \^rshapey_reg[8]_0\(0),
      R => rFSM_Current0
    );
\rShapeY_reg[4]\: unisim.vcomponents.FDSE
     port map (
      C => iClk,
      CE => cinst_n_0,
      D => \rShapeY[4]_i_1_n_0\,
      Q => \^rshapey_reg[8]_0\(1),
      S => rFSM_Current0
    );
\rShapeY_reg[5]\: unisim.vcomponents.FDSE
     port map (
      C => iClk,
      CE => cinst_n_0,
      D => \rShapeY[5]_i_1_n_0\,
      Q => \^rshapey_reg[8]_0\(2),
      S => rFSM_Current0
    );
\rShapeY_reg[6]\: unisim.vcomponents.FDSE
     port map (
      C => iClk,
      CE => cinst_n_0,
      D => \rShapeY[6]_i_1_n_0\,
      Q => \^rshapey_reg[8]_0\(3),
      S => rFSM_Current0
    );
\rShapeY_reg[7]\: unisim.vcomponents.FDSE
     port map (
      C => iClk,
      CE => cinst_n_0,
      D => \rShapeY[7]_i_1_n_0\,
      Q => \^rshapey_reg[8]_0\(4),
      S => rFSM_Current0
    );
\rShapeY_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => iClk,
      CE => cinst_n_0,
      D => \rShapeY[8]_i_2_n_0\,
      Q => \^rshapey_reg[8]_0\(5),
      R => rFSM_Current0
    );
w_Rst_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \rFSM_Current[2]_i_1_n_0\,
      I1 => \rLED[3]_i_3_n_0\,
      O => w_Rst_i_1_n_0
    );
w_Rst_reg: unisim.vcomponents.FDSE
     port map (
      C => iClk,
      CE => '1',
      D => w_Rst_i_1_n_0,
      Q => w_Rst,
      S => rFSM_Current0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_FSM_screen_0_0 is
  port (
    iClk : in STD_LOGIC;
    iRst : in STD_LOGIC;
    i_Rst : in STD_LOGIC;
    iPushUp : in STD_LOGIC;
    iPushDown : in STD_LOGIC;
    iPushLeft : in STD_LOGIC;
    iPushRight : in STD_LOGIC;
    oLEDUp : out STD_LOGIC;
    oLEDDown : out STD_LOGIC;
    oLEDLeft : out STD_LOGIC;
    oLEDRight : out STD_LOGIC;
    oShapeX : out STD_LOGIC_VECTOR ( 9 downto 0 );
    oShapeY : out STD_LOGIC_VECTOR ( 9 downto 0 );
    FSM_current : out STD_LOGIC_VECTOR ( 3 downto 0 );
    FSM_last : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_FSM_screen_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_FSM_screen_0_0 : entity is "design_1_FSM_screen_0_0,FSM_screen,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_FSM_screen_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_FSM_screen_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_FSM_screen_0_0 : entity is "FSM_screen,Vivado 2025.1";
end design_1_FSM_screen_0_0;

architecture STRUCTURE of design_1_FSM_screen_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^fsm_current\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \^fsm_last\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \^oshapex\ : STD_LOGIC_VECTOR ( 9 downto 3 );
  signal \^oshapey\ : STD_LOGIC_VECTOR ( 8 downto 3 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of i_Rst : signal is "xilinx.com:signal:reset:1.0 i_Rst RST";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of i_Rst : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of i_Rst : signal is "XIL_INTERFACENAME i_Rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
  FSM_current(3) <= \<const0>\;
  FSM_current(2 downto 0) <= \^fsm_current\(2 downto 0);
  FSM_last(3) <= \<const0>\;
  FSM_last(2 downto 0) <= \^fsm_last\(2 downto 0);
  oShapeX(9 downto 3) <= \^oshapex\(9 downto 3);
  oShapeX(2) <= \<const0>\;
  oShapeX(1) <= \<const0>\;
  oShapeX(0) <= \<const0>\;
  oShapeY(9) <= \<const0>\;
  oShapeY(8 downto 3) <= \^oshapey\(8 downto 3);
  oShapeY(2) <= \<const0>\;
  oShapeY(1) <= \<const0>\;
  oShapeY(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.design_1_FSM_screen_0_0_FSM_screen
     port map (
      FSM_last(2 downto 0) => \^fsm_last\(2 downto 0),
      Q(2 downto 0) => \^fsm_current\(2 downto 0),
      iClk => iClk,
      iPushDown => iPushDown,
      iPushLeft => iPushLeft,
      iPushRight => iPushRight,
      iPushUp => iPushUp,
      iRst => iRst,
      i_Rst => i_Rst,
      oLEDDown => oLEDDown,
      oLEDLeft => oLEDLeft,
      oLEDRight => oLEDRight,
      oLEDUp => oLEDUp,
      \rShapeX_reg[9]_0\(6 downto 0) => \^oshapex\(9 downto 3),
      \rShapeY_reg[8]_0\(5 downto 0) => \^oshapey\(8 downto 3)
    );
end STRUCTURE;
