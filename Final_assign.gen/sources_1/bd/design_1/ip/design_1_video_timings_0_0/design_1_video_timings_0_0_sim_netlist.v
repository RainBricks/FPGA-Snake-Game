// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Sun Nov 30 14:47:58 2025
// Host        : Rain running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/chr39/Desktop/DDC-verilog/Final_assign/Final_assign.gen/sources_1/bd/design_1/ip/design_1_video_timings_0_0/design_1_video_timings_0_0_sim_netlist.v
// Design      : design_1_video_timings_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_video_timings_0_0,video_timings,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "video_timings,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module design_1_video_timings_0_0
   (iClk,
    iRst,
    oCountH,
    oCountV,
    oHs,
    oVs);
  input iClk;
  input iRst;
  output [9:0]oCountH;
  output [9:0]oCountV;
  output oHs;
  output oVs;

  wire iClk;
  wire iRst;
  wire [9:0]oCountH;
  wire [9:0]oCountV;
  wire oHs;
  wire oVs;

  design_1_video_timings_0_0_video_timings inst
       (.Q(oCountV),
        .iClk(iClk),
        .iRst(iRst),
        .oCountH(oCountH),
        .oHs(oHs),
        .oVs(oVs));
endmodule

(* ORIG_REF_NAME = "video_timings" *) 
module design_1_video_timings_0_0_video_timings
   (Q,
    oCountH,
    oHs,
    oVs,
    iRst,
    iClk);
  output [9:0]Q;
  output [9:0]oCountH;
  output oHs;
  output oVs;
  input iRst;
  input iClk;

  wire [9:0]Q;
  wire iClk;
  wire iRst;
  wire [9:0]oCountH;
  wire \oCountH_current[9]_i_1_n_0 ;
  wire \oCountH_current[9]_i_3_n_0 ;
  wire \oCountH_current[9]_i_4_n_0 ;
  wire [9:0]oCountH_next;
  wire oCountV_current;
  wire \oCountV_current[0]_i_1_n_0 ;
  wire \oCountV_current[1]_i_1_n_0 ;
  wire \oCountV_current[2]_i_1_n_0 ;
  wire \oCountV_current[3]_i_1_n_0 ;
  wire \oCountV_current[3]_i_2_n_0 ;
  wire \oCountV_current[4]_i_1_n_0 ;
  wire \oCountV_current[5]_i_1_n_0 ;
  wire \oCountV_current[6]_i_1_n_0 ;
  wire \oCountV_current[7]_i_1_n_0 ;
  wire \oCountV_current[8]_i_1_n_0 ;
  wire \oCountV_current[8]_i_2_n_0 ;
  wire \oCountV_current[9]_i_2_n_0 ;
  wire \oCountV_current[9]_i_3_n_0 ;
  wire \oCountV_current[9]_i_4_n_0 ;
  wire \oCountV_current[9]_i_5_n_0 ;
  wire oHs;
  wire oHs_INST_0_i_1_n_0;
  wire oVs;
  wire oVs_INST_0_i_1_n_0;

  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \oCountH_current[0]_i_1 
       (.I0(oCountH[0]),
        .O(oCountH_next[0]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \oCountH_current[1]_i_1 
       (.I0(oCountH[0]),
        .I1(oCountH[1]),
        .O(oCountH_next[1]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \oCountH_current[2]_i_1 
       (.I0(oCountH[1]),
        .I1(oCountH[0]),
        .I2(oCountH[2]),
        .O(oCountH_next[2]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \oCountH_current[3]_i_1 
       (.I0(oCountH[2]),
        .I1(oCountH[0]),
        .I2(oCountH[1]),
        .I3(oCountH[3]),
        .O(oCountH_next[3]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \oCountH_current[4]_i_1 
       (.I0(oCountH[3]),
        .I1(oCountH[1]),
        .I2(oCountH[0]),
        .I3(oCountH[2]),
        .I4(oCountH[4]),
        .O(oCountH_next[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \oCountH_current[5]_i_1 
       (.I0(oCountH[4]),
        .I1(oCountH[2]),
        .I2(oCountH[0]),
        .I3(oCountH[1]),
        .I4(oCountH[3]),
        .I5(oCountH[5]),
        .O(oCountH_next[5]));
  LUT3 #(
    .INIT(8'hD2)) 
    \oCountH_current[6]_i_1 
       (.I0(oCountH[5]),
        .I1(\oCountH_current[9]_i_3_n_0 ),
        .I2(oCountH[6]),
        .O(oCountH_next[6]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hDF20)) 
    \oCountH_current[7]_i_1 
       (.I0(oCountH[6]),
        .I1(\oCountH_current[9]_i_3_n_0 ),
        .I2(oCountH[5]),
        .I3(oCountH[7]),
        .O(oCountH_next[7]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hF7FF0800)) 
    \oCountH_current[8]_i_1 
       (.I0(oCountH[7]),
        .I1(oCountH[5]),
        .I2(\oCountH_current[9]_i_3_n_0 ),
        .I3(oCountH[6]),
        .I4(oCountH[8]),
        .O(oCountH_next[8]));
  LUT3 #(
    .INIT(8'hF4)) 
    \oCountH_current[9]_i_1 
       (.I0(\oCountH_current[9]_i_3_n_0 ),
        .I1(\oCountH_current[9]_i_4_n_0 ),
        .I2(iRst),
        .O(\oCountH_current[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF7FFFFFF08000000)) 
    \oCountH_current[9]_i_2 
       (.I0(oCountH[8]),
        .I1(oCountH[6]),
        .I2(\oCountH_current[9]_i_3_n_0 ),
        .I3(oCountH[5]),
        .I4(oCountH[7]),
        .I5(oCountH[9]),
        .O(oCountH_next[9]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \oCountH_current[9]_i_3 
       (.I0(oCountH[3]),
        .I1(oCountH[1]),
        .I2(oCountH[0]),
        .I3(oCountH[2]),
        .I4(oCountH[4]),
        .O(\oCountH_current[9]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h01000000)) 
    \oCountH_current[9]_i_4 
       (.I0(oCountH[5]),
        .I1(oCountH[6]),
        .I2(oCountH[7]),
        .I3(oCountH[9]),
        .I4(oCountH[8]),
        .O(\oCountH_current[9]_i_4_n_0 ));
  FDRE \oCountH_current_reg[0] 
       (.C(iClk),
        .CE(1'b1),
        .D(oCountH_next[0]),
        .Q(oCountH[0]),
        .R(\oCountH_current[9]_i_1_n_0 ));
  FDRE \oCountH_current_reg[1] 
       (.C(iClk),
        .CE(1'b1),
        .D(oCountH_next[1]),
        .Q(oCountH[1]),
        .R(\oCountH_current[9]_i_1_n_0 ));
  FDRE \oCountH_current_reg[2] 
       (.C(iClk),
        .CE(1'b1),
        .D(oCountH_next[2]),
        .Q(oCountH[2]),
        .R(\oCountH_current[9]_i_1_n_0 ));
  FDRE \oCountH_current_reg[3] 
       (.C(iClk),
        .CE(1'b1),
        .D(oCountH_next[3]),
        .Q(oCountH[3]),
        .R(\oCountH_current[9]_i_1_n_0 ));
  FDRE \oCountH_current_reg[4] 
       (.C(iClk),
        .CE(1'b1),
        .D(oCountH_next[4]),
        .Q(oCountH[4]),
        .R(\oCountH_current[9]_i_1_n_0 ));
  FDRE \oCountH_current_reg[5] 
       (.C(iClk),
        .CE(1'b1),
        .D(oCountH_next[5]),
        .Q(oCountH[5]),
        .R(\oCountH_current[9]_i_1_n_0 ));
  FDRE \oCountH_current_reg[6] 
       (.C(iClk),
        .CE(1'b1),
        .D(oCountH_next[6]),
        .Q(oCountH[6]),
        .R(\oCountH_current[9]_i_1_n_0 ));
  FDRE \oCountH_current_reg[7] 
       (.C(iClk),
        .CE(1'b1),
        .D(oCountH_next[7]),
        .Q(oCountH[7]),
        .R(\oCountH_current[9]_i_1_n_0 ));
  FDRE \oCountH_current_reg[8] 
       (.C(iClk),
        .CE(1'b1),
        .D(oCountH_next[8]),
        .Q(oCountH[8]),
        .R(\oCountH_current[9]_i_1_n_0 ));
  FDRE \oCountH_current_reg[9] 
       (.C(iClk),
        .CE(1'b1),
        .D(oCountH_next[9]),
        .Q(oCountH[9]),
        .R(\oCountH_current[9]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h00FF00BF)) 
    \oCountV_current[0]_i_1 
       (.I0(\oCountV_current[3]_i_2_n_0 ),
        .I1(Q[3]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[1]),
        .O(\oCountV_current[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \oCountV_current[1]_i_1 
       (.I0(Q[0]),
        .I1(Q[1]),
        .O(\oCountV_current[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h33CCCCC4)) 
    \oCountV_current[2]_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(\oCountV_current[3]_i_2_n_0 ),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\oCountV_current[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h66CCCCC4)) 
    \oCountV_current[3]_i_1 
       (.I0(Q[2]),
        .I1(Q[3]),
        .I2(\oCountV_current[3]_i_2_n_0 ),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\oCountV_current[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFEFFFFFFFF)) 
    \oCountV_current[3]_i_2 
       (.I0(Q[5]),
        .I1(Q[6]),
        .I2(Q[8]),
        .I3(Q[7]),
        .I4(Q[4]),
        .I5(Q[9]),
        .O(\oCountV_current[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \oCountV_current[4]_i_1 
       (.I0(Q[2]),
        .I1(Q[3]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .O(\oCountV_current[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \oCountV_current[5]_i_1 
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[3]),
        .I4(Q[2]),
        .I5(Q[5]),
        .O(\oCountV_current[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hBF40)) 
    \oCountV_current[6]_i_1 
       (.I0(\oCountV_current[8]_i_2_n_0 ),
        .I1(Q[4]),
        .I2(Q[5]),
        .I3(Q[6]),
        .O(\oCountV_current[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hBFFF4000)) 
    \oCountV_current[7]_i_1 
       (.I0(\oCountV_current[8]_i_2_n_0 ),
        .I1(Q[5]),
        .I2(Q[4]),
        .I3(Q[6]),
        .I4(Q[7]),
        .O(\oCountV_current[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBFFFFFFF40000000)) 
    \oCountV_current[8]_i_1 
       (.I0(\oCountV_current[8]_i_2_n_0 ),
        .I1(Q[6]),
        .I2(Q[4]),
        .I3(Q[5]),
        .I4(Q[7]),
        .I5(Q[8]),
        .O(\oCountV_current[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \oCountV_current[8]_i_2 
       (.I0(Q[1]),
        .I1(Q[0]),
        .I2(Q[3]),
        .I3(Q[2]),
        .O(\oCountV_current[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000008)) 
    \oCountV_current[9]_i_1 
       (.I0(oCountH[8]),
        .I1(oCountH[9]),
        .I2(oCountH[7]),
        .I3(oCountH[6]),
        .I4(oCountH[5]),
        .I5(\oCountH_current[9]_i_3_n_0 ),
        .O(oCountV_current));
  LUT6 #(
    .INIT(64'hEFFF1000EFFC1000)) 
    \oCountV_current[9]_i_2 
       (.I0(\oCountV_current[9]_i_3_n_0 ),
        .I1(\oCountV_current[9]_i_4_n_0 ),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[9]),
        .I5(\oCountV_current[9]_i_5_n_0 ),
        .O(\oCountV_current[9]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \oCountV_current[9]_i_3 
       (.I0(Q[7]),
        .I1(Q[5]),
        .I2(Q[4]),
        .I3(Q[6]),
        .I4(Q[8]),
        .O(\oCountV_current[9]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \oCountV_current[9]_i_4 
       (.I0(Q[2]),
        .I1(Q[3]),
        .O(\oCountV_current[9]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \oCountV_current[9]_i_5 
       (.I0(Q[4]),
        .I1(Q[7]),
        .I2(Q[8]),
        .I3(Q[6]),
        .I4(Q[5]),
        .O(\oCountV_current[9]_i_5_n_0 ));
  FDRE \oCountV_current_reg[0] 
       (.C(iClk),
        .CE(oCountV_current),
        .D(\oCountV_current[0]_i_1_n_0 ),
        .Q(Q[0]),
        .R(iRst));
  FDRE \oCountV_current_reg[1] 
       (.C(iClk),
        .CE(oCountV_current),
        .D(\oCountV_current[1]_i_1_n_0 ),
        .Q(Q[1]),
        .R(iRst));
  FDRE \oCountV_current_reg[2] 
       (.C(iClk),
        .CE(oCountV_current),
        .D(\oCountV_current[2]_i_1_n_0 ),
        .Q(Q[2]),
        .R(iRst));
  FDRE \oCountV_current_reg[3] 
       (.C(iClk),
        .CE(oCountV_current),
        .D(\oCountV_current[3]_i_1_n_0 ),
        .Q(Q[3]),
        .R(iRst));
  FDRE \oCountV_current_reg[4] 
       (.C(iClk),
        .CE(oCountV_current),
        .D(\oCountV_current[4]_i_1_n_0 ),
        .Q(Q[4]),
        .R(iRst));
  FDRE \oCountV_current_reg[5] 
       (.C(iClk),
        .CE(oCountV_current),
        .D(\oCountV_current[5]_i_1_n_0 ),
        .Q(Q[5]),
        .R(iRst));
  FDRE \oCountV_current_reg[6] 
       (.C(iClk),
        .CE(oCountV_current),
        .D(\oCountV_current[6]_i_1_n_0 ),
        .Q(Q[6]),
        .R(iRst));
  FDRE \oCountV_current_reg[7] 
       (.C(iClk),
        .CE(oCountV_current),
        .D(\oCountV_current[7]_i_1_n_0 ),
        .Q(Q[7]),
        .R(iRst));
  FDRE \oCountV_current_reg[8] 
       (.C(iClk),
        .CE(oCountV_current),
        .D(\oCountV_current[8]_i_1_n_0 ),
        .Q(Q[8]),
        .R(iRst));
  FDRE \oCountV_current_reg[9] 
       (.C(iClk),
        .CE(oCountV_current),
        .D(\oCountV_current[9]_i_2_n_0 ),
        .Q(Q[9]),
        .R(iRst));
  LUT2 #(
    .INIT(4'hE)) 
    oHs_INST_0
       (.I0(oHs_INST_0_i_1_n_0),
        .I1(iRst),
        .O(oHs));
  LUT6 #(
    .INIT(64'hFFFF81FFFFFFFFFF)) 
    oHs_INST_0_i_1
       (.I0(oCountH[6]),
        .I1(oCountH[5]),
        .I2(oCountH[4]),
        .I3(oCountH[7]),
        .I4(oCountH[8]),
        .I5(oCountH[9]),
        .O(oHs_INST_0_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFFFEFFF)) 
    oVs_INST_0
       (.I0(oVs_INST_0_i_1_n_0),
        .I1(Q[4]),
        .I2(Q[3]),
        .I3(Q[1]),
        .I4(Q[2]),
        .O(oVs));
  LUT6 #(
    .INIT(64'hEFFFFFFFFFFFFFFF)) 
    oVs_INST_0_i_1
       (.I0(Q[9]),
        .I1(iRst),
        .I2(Q[7]),
        .I3(Q[8]),
        .I4(Q[6]),
        .I5(Q[5]),
        .O(oVs_INST_0_i_1_n_0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
