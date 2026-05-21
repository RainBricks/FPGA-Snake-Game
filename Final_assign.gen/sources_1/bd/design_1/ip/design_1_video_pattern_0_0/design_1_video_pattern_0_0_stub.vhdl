-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
-- Date        : Fri Dec  5 18:25:22 2025
-- Host        : Rain running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/chr39/Desktop/DDC-verilog/Final_assign/Final_assign.gen/sources_1/bd/design_1/ip/design_1_video_pattern_0_0/design_1_video_pattern_0_0_stub.vhdl
-- Design      : design_1_video_pattern_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_video_pattern_0_0 is
  Port ( 
    iClk : in STD_LOGIC;
    iRst : in STD_LOGIC;
    CountH : in STD_LOGIC_VECTOR ( 9 downto 0 );
    CountV : in STD_LOGIC_VECTOR ( 9 downto 0 );
    oShapeX : in STD_LOGIC_VECTOR ( 9 downto 0 );
    oShapeY : in STD_LOGIC_VECTOR ( 9 downto 0 );
    FSM_current : in STD_LOGIC_VECTOR ( 3 downto 0 );
    FSM_last : in STD_LOGIC_VECTOR ( 3 downto 0 );
    oGreen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    oBlue : out STD_LOGIC_VECTOR ( 7 downto 0 );
    oRed : out STD_LOGIC_VECTOR ( 7 downto 0 );
    oActive : out STD_LOGIC;
    o_Rst : out STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_video_pattern_0_0 : entity is "design_1_video_pattern_0_0,video_pattern,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1_video_pattern_0_0 : entity is "design_1_video_pattern_0_0,video_pattern,{x_ipProduct=Vivado 2025.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=video_pattern,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,WIDTH=640,H_FP=16,H_PW=96,H_BP=48,H_TOT=800,H_bits=10,HEIGHT=480,V_FP=10,V_PW=2,V_BP=33,V_TOT=525,V_bits=10,SCREENSIZE=307200,X_INIT=320,Y_INIT=240,SIZE1=40,QUEUE_LENGTH=192,Q_bits=9}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_video_pattern_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_video_pattern_0_0 : entity is "module_ref";
end design_1_video_pattern_0_0;

architecture stub of design_1_video_pattern_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "iClk,iRst,CountH[9:0],CountV[9:0],oShapeX[9:0],oShapeY[9:0],FSM_current[3:0],FSM_last[3:0],oGreen[7:0],oBlue[7:0],oRed[7:0],oActive,o_Rst";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of o_Rst : signal is "xilinx.com:signal:reset:1.0 o_Rst RST";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of o_Rst : signal is "master";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of o_Rst : signal is "XIL_INTERFACENAME o_Rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "video_pattern,Vivado 2025.1";
begin
end;
