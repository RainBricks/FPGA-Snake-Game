// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Sun Nov 30 14:47:58 2025
// Host        : Rain running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/chr39/Desktop/DDC-verilog/Final_assign/Final_assign.gen/sources_1/bd/design_1/ip/design_1_video_timings_0_0/design_1_video_timings_0_0_stub.v
// Design      : design_1_video_timings_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "design_1_video_timings_0_0,video_timings,{}" *) (* CORE_GENERATION_INFO = "design_1_video_timings_0_0,video_timings,{x_ipProduct=Vivado 2025.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=video_timings,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,WIDTH=640,H_FP=16,H_PW=96,H_BP=48,H_TOT=800,H_bits=10,HEIGHT=480,V_FP=10,V_PW=2,V_BP=33,V_TOT=525,V_bits=10}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "module_ref" *) (* X_CORE_INFO = "video_timings,Vivado 2025.1" *) 
module design_1_video_timings_0_0(iClk, iRst, oCountH, oCountV, oHs, oVs)
/* synthesis syn_black_box black_box_pad_pin="iRst,oCountH[9:0],oCountV[9:0],oHs,oVs" */
/* synthesis syn_force_seq_prim="iClk" */;
  input iClk /* synthesis syn_isclock = 1 */;
  input iRst;
  output [9:0]oCountH;
  output [9:0]oCountV;
  output oHs;
  output oVs;
endmodule
