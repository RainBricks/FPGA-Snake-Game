// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Fri Dec  5 18:25:22 2025
// Host        : Rain running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/chr39/Desktop/DDC-verilog/Final_assign/Final_assign.gen/sources_1/bd/design_1/ip/design_1_video_pattern_0_0/design_1_video_pattern_0_0_stub.v
// Design      : design_1_video_pattern_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "design_1_video_pattern_0_0,video_pattern,{}" *) (* CORE_GENERATION_INFO = "design_1_video_pattern_0_0,video_pattern,{x_ipProduct=Vivado 2025.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=video_pattern,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,WIDTH=640,H_FP=16,H_PW=96,H_BP=48,H_TOT=800,H_bits=10,HEIGHT=480,V_FP=10,V_PW=2,V_BP=33,V_TOT=525,V_bits=10,SCREENSIZE=307200,X_INIT=320,Y_INIT=240,SIZE1=40,QUEUE_LENGTH=192,Q_bits=9}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "module_ref" *) (* X_CORE_INFO = "video_pattern,Vivado 2025.1" *) 
module design_1_video_pattern_0_0(iClk, iRst, CountH, CountV, oShapeX, oShapeY, 
  FSM_current, FSM_last, oGreen, oBlue, oRed, oActive, o_Rst)
/* synthesis syn_black_box black_box_pad_pin="iRst,CountH[9:0],CountV[9:0],oShapeX[9:0],oShapeY[9:0],FSM_current[3:0],FSM_last[3:0],oGreen[7:0],oBlue[7:0],oRed[7:0],oActive,o_Rst" */
/* synthesis syn_force_seq_prim="iClk" */;
  input iClk /* synthesis syn_isclock = 1 */;
  input iRst;
  input [9:0]CountH;
  input [9:0]CountV;
  input [9:0]oShapeX;
  input [9:0]oShapeY;
  input [3:0]FSM_current;
  input [3:0]FSM_last;
  output [7:0]oGreen;
  output [7:0]oBlue;
  output [7:0]oRed;
  output oActive;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 o_Rst RST" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME o_Rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) output o_Rst;
endmodule
