//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
//Date        : Fri Dec  5 18:21:03 2025
//Host        : Rain running 64-bit major release  (build 9200)
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=11,numReposBlks=11,numNonXlnxBlks=1,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=8,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
   (TMDS_Clk_n,
    TMDS_Clk_p,
    TMDS_Data_n,
    TMDS_Data_p,
    iClk,
    iPushDown,
    iPushLeft,
    iPushRight,
    iPushUp,
    iRst,
    oLEDDown,
    oLEDLeft,
    oLEDRight,
    oLEDUp);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.TMDS_CLK_N CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.TMDS_CLK_N, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) output TMDS_Clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.TMDS_CLK_P CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.TMDS_CLK_P, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) output TMDS_Clk_p;
  output [2:0]TMDS_Data_n;
  output [2:0]TMDS_Data_p;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ICLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ICLK, CLK_DOMAIN design_1_iClk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input iClk;
  input iPushDown;
  input iPushLeft;
  input iPushRight;
  input iPushUp;
  input iRst;
  output oLEDDown;
  output oLEDLeft;
  output oLEDRight;
  output oLEDUp;

  wire Debounce_Switch_0_o_Switch;
  wire Debounce_Switch_1_o_Switch;
  wire Debounce_Switch_2_o_Switch;
  wire Debounce_Switch_3_o_Switch;
  wire Debounce_Switch_4_o_Switch;
  wire [3:0]FSM_screen_0_FSM_current;
  wire [3:0]FSM_screen_0_FSM_last;
  wire [9:0]FSM_screen_0_oShapeX;
  wire [9:0]FSM_screen_0_oShapeY;
  wire TMDS_Clk_n;
  wire TMDS_Clk_p;
  wire [2:0]TMDS_Data_n;
  wire [2:0]TMDS_Data_p;
  wire clk_wiz_0_clk_125;
  wire clk_wiz_0_clk_25;
  wire iClk;
  wire iPushDown;
  wire iPushLeft;
  wire iPushRight;
  wire iPushUp;
  wire iRst;
  wire oLEDDown;
  wire oLEDLeft;
  wire oLEDRight;
  wire oLEDUp;
  wire video_pattern_0_oActive;
  wire [7:0]video_pattern_0_oBlue;
  wire [7:0]video_pattern_0_oGreen;
  wire [7:0]video_pattern_0_oRed;
  wire video_pattern_0_o_Rst;
  wire [9:0]video_timings_0_oCountH;
  wire [9:0]video_timings_0_oCountV;
  wire video_timings_0_oHs;
  wire video_timings_0_oVs;
  wire [23:0]xlconcat_0_dout;

  design_1_Debounce_Switch_0_0 Debounce_Switch_0
       (.i_Clk(clk_wiz_0_clk_25),
        .i_Switch(iPushUp),
        .o_Switch(Debounce_Switch_0_o_Switch));
  design_1_Debounce_Switch_1_0 Debounce_Switch_1
       (.i_Clk(clk_wiz_0_clk_25),
        .i_Switch(iPushDown),
        .o_Switch(Debounce_Switch_1_o_Switch));
  design_1_Debounce_Switch_2_0 Debounce_Switch_2
       (.i_Clk(clk_wiz_0_clk_25),
        .i_Switch(iPushLeft),
        .o_Switch(Debounce_Switch_2_o_Switch));
  design_1_Debounce_Switch_3_0 Debounce_Switch_3
       (.i_Clk(clk_wiz_0_clk_25),
        .i_Switch(iPushRight),
        .o_Switch(Debounce_Switch_3_o_Switch));
  design_1_Debounce_Switch_4_0 Debounce_Switch_4
       (.i_Clk(clk_wiz_0_clk_25),
        .i_Switch(iRst),
        .o_Switch(Debounce_Switch_4_o_Switch));
  design_1_FSM_screen_0_0 FSM_screen_0
       (.FSM_current(FSM_screen_0_FSM_current),
        .FSM_last(FSM_screen_0_FSM_last),
        .iClk(clk_wiz_0_clk_25),
        .iPushDown(Debounce_Switch_1_o_Switch),
        .iPushLeft(Debounce_Switch_2_o_Switch),
        .iPushRight(Debounce_Switch_3_o_Switch),
        .iPushUp(Debounce_Switch_0_o_Switch),
        .iRst(Debounce_Switch_4_o_Switch),
        .i_Rst(video_pattern_0_o_Rst),
        .oLEDDown(oLEDDown),
        .oLEDLeft(oLEDLeft),
        .oLEDRight(oLEDRight),
        .oLEDUp(oLEDUp),
        .oShapeX(FSM_screen_0_oShapeX),
        .oShapeY(FSM_screen_0_oShapeY));
  design_1_clk_wiz_0_0 clk_wiz_0
       (.clk_125(clk_wiz_0_clk_125),
        .clk_25(clk_wiz_0_clk_25),
        .clk_in1(iClk));
  design_1_rgb2dvi_0_0 rgb2dvi_0
       (.PixelClk(clk_wiz_0_clk_25),
        .SerialClk(clk_wiz_0_clk_125),
        .TMDS_Clk_n(TMDS_Clk_n),
        .TMDS_Clk_p(TMDS_Clk_p),
        .TMDS_Data_n(TMDS_Data_n),
        .TMDS_Data_p(TMDS_Data_p),
        .aRst(Debounce_Switch_4_o_Switch),
        .vid_pData(xlconcat_0_dout),
        .vid_pHSync(video_timings_0_oHs),
        .vid_pVDE(video_pattern_0_oActive),
        .vid_pVSync(video_timings_0_oVs));
  design_1_video_pattern_0_0 video_pattern_0
       (.CountH(video_timings_0_oCountH),
        .CountV(video_timings_0_oCountV),
        .FSM_current(FSM_screen_0_FSM_current),
        .FSM_last(FSM_screen_0_FSM_last),
        .iClk(clk_wiz_0_clk_25),
        .iRst(Debounce_Switch_4_o_Switch),
        .oActive(video_pattern_0_oActive),
        .oBlue(video_pattern_0_oBlue),
        .oGreen(video_pattern_0_oGreen),
        .oRed(video_pattern_0_oRed),
        .oShapeX(FSM_screen_0_oShapeX),
        .oShapeY(FSM_screen_0_oShapeY),
        .o_Rst(video_pattern_0_o_Rst));
  design_1_video_timings_0_0 video_timings_0
       (.iClk(clk_wiz_0_clk_25),
        .iRst(Debounce_Switch_4_o_Switch),
        .oCountH(video_timings_0_oCountH),
        .oCountV(video_timings_0_oCountV),
        .oHs(video_timings_0_oHs),
        .oVs(video_timings_0_oVs));
  design_1_xlconcat_0_0 xlconcat_0
       (.In0(video_pattern_0_oGreen),
        .In1(video_pattern_0_oBlue),
        .In2(video_pattern_0_oRed),
        .dout(xlconcat_0_dout));
endmodule
