// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Fri Dec  5 15:44:15 2025
// Host        : Rain running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/chr39/Desktop/DDC-verilog/Final_assign/Final_assign.gen/sources_1/bd/design_1/ip/design_1_FSM_screen_0_0/design_1_FSM_screen_0_0_sim_netlist.v
// Design      : design_1_FSM_screen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_FSM_screen_0_0,FSM_screen,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "FSM_screen,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module design_1_FSM_screen_0_0
   (iClk,
    iRst,
    i_Rst,
    iPushUp,
    iPushDown,
    iPushLeft,
    iPushRight,
    oLEDUp,
    oLEDDown,
    oLEDLeft,
    oLEDRight,
    oShapeX,
    oShapeY,
    FSM_current,
    FSM_last);
  input iClk;
  input iRst;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 i_Rst RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME i_Rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input i_Rst;
  input iPushUp;
  input iPushDown;
  input iPushLeft;
  input iPushRight;
  output oLEDUp;
  output oLEDDown;
  output oLEDLeft;
  output oLEDRight;
  output [9:0]oShapeX;
  output [9:0]oShapeY;
  output [3:0]FSM_current;
  output [3:0]FSM_last;

  wire \<const0> ;
  wire [2:0]\^FSM_current ;
  wire [2:0]\^FSM_last ;
  wire iClk;
  wire iPushDown;
  wire iPushLeft;
  wire iPushRight;
  wire iPushUp;
  wire iRst;
  wire i_Rst;
  wire oLEDDown;
  wire oLEDLeft;
  wire oLEDRight;
  wire oLEDUp;
  wire [9:3]\^oShapeX ;
  wire [8:3]\^oShapeY ;

  assign FSM_current[3] = \<const0> ;
  assign FSM_current[2:0] = \^FSM_current [2:0];
  assign FSM_last[3] = \<const0> ;
  assign FSM_last[2:0] = \^FSM_last [2:0];
  assign oShapeX[9:3] = \^oShapeX [9:3];
  assign oShapeX[2] = \<const0> ;
  assign oShapeX[1] = \<const0> ;
  assign oShapeX[0] = \<const0> ;
  assign oShapeY[9] = \<const0> ;
  assign oShapeY[8:3] = \^oShapeY [8:3];
  assign oShapeY[2] = \<const0> ;
  assign oShapeY[1] = \<const0> ;
  assign oShapeY[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  design_1_FSM_screen_0_0_FSM_screen inst
       (.FSM_last(\^FSM_last ),
        .Q(\^FSM_current ),
        .iClk(iClk),
        .iPushDown(iPushDown),
        .iPushLeft(iPushLeft),
        .iPushRight(iPushRight),
        .iPushUp(iPushUp),
        .iRst(iRst),
        .i_Rst(i_Rst),
        .oLEDDown(oLEDDown),
        .oLEDLeft(oLEDLeft),
        .oLEDRight(oLEDRight),
        .oLEDUp(oLEDUp),
        .\rShapeX_reg[9]_0 (\^oShapeX ),
        .\rShapeY_reg[8]_0 (\^oShapeY ));
endmodule

(* ORIG_REF_NAME = "FSM_screen" *) 
module design_1_FSM_screen_0_0_FSM_screen
   (Q,
    \rShapeX_reg[9]_0 ,
    \rShapeY_reg[8]_0 ,
    oLEDUp,
    oLEDDown,
    oLEDLeft,
    oLEDRight,
    FSM_last,
    iPushDown,
    iPushUp,
    iPushRight,
    iClk,
    iRst,
    i_Rst,
    iPushLeft);
  output [2:0]Q;
  output [6:0]\rShapeX_reg[9]_0 ;
  output [5:0]\rShapeY_reg[8]_0 ;
  output oLEDUp;
  output oLEDDown;
  output oLEDLeft;
  output oLEDRight;
  output [2:0]FSM_last;
  input iPushDown;
  input iPushUp;
  input iPushRight;
  input iClk;
  input iRst;
  input i_Rst;
  input iPushLeft;

  wire [2:0]FSM_last;
  wire [2:0]Q;
  wire cinst_n_0;
  wire cinst_n_1;
  wire cinst_n_2;
  wire iClk;
  wire iPushDown;
  wire iPushLeft;
  wire iPushRight;
  wire iPushUp;
  wire iRst;
  wire i_Rst;
  wire oLEDDown;
  wire oLEDLeft;
  wire oLEDRight;
  wire oLEDUp;
  wire [9:3]p_1_in;
  wire rFSM_Current0;
  wire \rFSM_Current[0]_i_1_n_0 ;
  wire \rFSM_Current[0]_i_2_n_0 ;
  wire \rFSM_Current[0]_i_3_n_0 ;
  wire \rFSM_Current[0]_i_4_n_0 ;
  wire \rFSM_Current[1]_i_1_n_0 ;
  wire \rFSM_Current[1]_i_2_n_0 ;
  wire \rFSM_Current[1]_i_3_n_0 ;
  wire \rFSM_Current[1]_i_4_n_0 ;
  wire \rFSM_Current[2]_i_1_n_0 ;
  wire \rFSM_Current[2]_i_2_n_0 ;
  wire rLED;
  wire \rLED[0]_i_1_n_0 ;
  wire \rLED[0]_i_2_n_0 ;
  wire \rLED[1]_i_1_n_0 ;
  wire \rLED[1]_i_2_n_0 ;
  wire \rLED[1]_i_3_n_0 ;
  wire \rLED[2]_i_1_n_0 ;
  wire \rLED[2]_i_2_n_0 ;
  wire \rLED[3]_i_2_n_0 ;
  wire \rLED[3]_i_3_n_0 ;
  wire \rLED[3]_i_5_n_0 ;
  wire \rLED[3]_i_6_n_0 ;
  wire \rLED[3]_i_7_n_0 ;
  wire \rLED[3]_i_8_n_0 ;
  wire \rShapeX[7]_i_2_n_0 ;
  wire \rShapeX[7]_i_3_n_0 ;
  wire \rShapeX[7]_i_4_n_0 ;
  wire \rShapeX[8]_i_2_n_0 ;
  wire \rShapeX[8]_i_3_n_0 ;
  wire \rShapeX[8]_i_4_n_0 ;
  wire \rShapeX[8]_i_5_n_0 ;
  wire \rShapeX[9]_i_15_n_0 ;
  wire \rShapeX[9]_i_4_n_0 ;
  wire \rShapeX[9]_i_6_n_0 ;
  wire \rShapeX[9]_i_7_n_0 ;
  wire \rShapeX[9]_i_8_n_0 ;
  wire [6:0]\rShapeX_reg[9]_0 ;
  wire \rShapeY[3]_i_1_n_0 ;
  wire \rShapeY[4]_i_1_n_0 ;
  wire \rShapeY[5]_i_1_n_0 ;
  wire \rShapeY[5]_i_2_n_0 ;
  wire \rShapeY[5]_i_3_n_0 ;
  wire \rShapeY[6]_i_1_n_0 ;
  wire \rShapeY[6]_i_2_n_0 ;
  wire \rShapeY[7]_i_1_n_0 ;
  wire \rShapeY[7]_i_2_n_0 ;
  wire \rShapeY[8]_i_2_n_0 ;
  wire \rShapeY[8]_i_3_n_0 ;
  wire \rShapeY[8]_i_4_n_0 ;
  wire [5:0]\rShapeY_reg[8]_0 ;
  wire w_Rst;
  wire w_Rst_i_1_n_0;

  design_1_FSM_screen_0_0_counter cinst
       (.E(cinst_n_0),
        .Q(Q[2:1]),
        .iClk(iClk),
        .iRst(iRst),
        .\rFSM_Current_reg[1] (cinst_n_1),
        .\rLED_reg[0] (\rLED[3]_i_8_n_0 ),
        .\rLED_reg[3] (cinst_n_2),
        .\rShapeX_reg[3] (\rFSM_Current[2]_i_1_n_0 ),
        .\rShapeY_reg[3] (\rShapeX[9]_i_4_n_0 ),
        .\rShapeY_reg[3]_0 (\rLED[3]_i_3_n_0 ),
        .w_Rst(w_Rst));
  LUT6 #(
    .INIT(64'h0DFD0DFD0FFDFFFD)) 
    \rFSM_Current[0]_i_1 
       (.I0(\rFSM_Current[0]_i_2_n_0 ),
        .I1(\rFSM_Current[0]_i_3_n_0 ),
        .I2(Q[2]),
        .I3(\rFSM_Current[2]_i_2_n_0 ),
        .I4(iPushRight),
        .I5(\rFSM_Current[0]_i_4_n_0 ),
        .O(\rFSM_Current[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5FFF5FFF55DD55FF)) 
    \rFSM_Current[0]_i_2 
       (.I0(Q[1]),
        .I1(iPushDown),
        .I2(iPushUp),
        .I3(Q[0]),
        .I4(iPushLeft),
        .I5(iPushRight),
        .O(\rFSM_Current[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00000010)) 
    \rFSM_Current[0]_i_3 
       (.I0(Q[1]),
        .I1(iPushDown),
        .I2(iPushUp),
        .I3(iPushRight),
        .I4(Q[0]),
        .O(\rFSM_Current[0]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rFSM_Current[0]_i_4 
       (.I0(iPushDown),
        .I1(iPushLeft),
        .O(\rFSM_Current[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0050005003530053)) 
    \rFSM_Current[1]_i_1 
       (.I0(\rFSM_Current[1]_i_2_n_0 ),
        .I1(\rFSM_Current[1]_i_3_n_0 ),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(\rFSM_Current[1]_i_4_n_0 ),
        .O(\rFSM_Current[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h545400FC)) 
    \rFSM_Current[1]_i_2 
       (.I0(iPushUp),
        .I1(iPushRight),
        .I2(iPushLeft),
        .I3(iPushDown),
        .I4(Q[0]),
        .O(\rFSM_Current[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hFAFAFFB8)) 
    \rFSM_Current[1]_i_3 
       (.I0(iPushLeft),
        .I1(Q[0]),
        .I2(iPushRight),
        .I3(Q[1]),
        .I4(Q[2]),
        .O(\rFSM_Current[1]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \rFSM_Current[1]_i_4 
       (.I0(iPushDown),
        .I1(iPushUp),
        .O(\rFSM_Current[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h222222222222222A)) 
    \rFSM_Current[2]_i_1 
       (.I0(Q[2]),
        .I1(\rFSM_Current[2]_i_2_n_0 ),
        .I2(iPushLeft),
        .I3(iPushRight),
        .I4(iPushUp),
        .I5(iPushDown),
        .O(\rFSM_Current[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rFSM_Current[2]_i_2 
       (.I0(Q[0]),
        .I1(Q[1]),
        .O(\rFSM_Current[2]_i_2_n_0 ));
  FDSE \rFSM_Current_reg[0] 
       (.C(iClk),
        .CE(1'b1),
        .D(\rFSM_Current[0]_i_1_n_0 ),
        .Q(Q[0]),
        .S(rFSM_Current0));
  FDRE \rFSM_Current_reg[1] 
       (.C(iClk),
        .CE(1'b1),
        .D(\rFSM_Current[1]_i_1_n_0 ),
        .Q(Q[1]),
        .R(rFSM_Current0));
  FDSE \rFSM_Current_reg[2] 
       (.C(iClk),
        .CE(1'b1),
        .D(\rFSM_Current[2]_i_1_n_0 ),
        .Q(Q[2]),
        .S(rFSM_Current0));
  FDSE \rFSM_Last_reg[0] 
       (.C(iClk),
        .CE(1'b1),
        .D(Q[0]),
        .Q(FSM_last[0]),
        .S(rFSM_Current0));
  FDRE \rFSM_Last_reg[1] 
       (.C(iClk),
        .CE(1'b1),
        .D(Q[1]),
        .Q(FSM_last[1]),
        .R(rFSM_Current0));
  FDSE \rFSM_Last_reg[2] 
       (.C(iClk),
        .CE(1'b1),
        .D(Q[2]),
        .Q(FSM_last[2]),
        .S(rFSM_Current0));
  LUT6 #(
    .INIT(64'hEEEEF4FFEEEE0400)) 
    \rLED[0]_i_1 
       (.I0(\rLED[3]_i_3_n_0 ),
        .I1(cinst_n_2),
        .I2(Q[0]),
        .I3(\rLED[1]_i_2_n_0 ),
        .I4(\rLED[0]_i_2_n_0 ),
        .I5(oLEDRight),
        .O(\rLED[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \rLED[0]_i_2 
       (.I0(\rFSM_Current[0]_i_1_n_0 ),
        .I1(\rFSM_Current[2]_i_1_n_0 ),
        .I2(\rFSM_Current[1]_i_1_n_0 ),
        .O(\rLED[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hEEEE4FFFEEEE4000)) 
    \rLED[1]_i_1 
       (.I0(\rLED[3]_i_3_n_0 ),
        .I1(cinst_n_2),
        .I2(Q[0]),
        .I3(\rLED[1]_i_2_n_0 ),
        .I4(\rLED[1]_i_3_n_0 ),
        .I5(oLEDLeft),
        .O(\rLED[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \rLED[1]_i_2 
       (.I0(Q[1]),
        .I1(Q[2]),
        .O(\rLED[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \rLED[1]_i_3 
       (.I0(\rFSM_Current[0]_i_1_n_0 ),
        .I1(\rFSM_Current[2]_i_1_n_0 ),
        .I2(\rFSM_Current[1]_i_1_n_0 ),
        .O(\rLED[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hEEEEF4FFEEEE0400)) 
    \rLED[2]_i_1 
       (.I0(\rLED[3]_i_3_n_0 ),
        .I1(cinst_n_2),
        .I2(Q[0]),
        .I3(\rLED[3]_i_5_n_0 ),
        .I4(\rLED[2]_i_2_n_0 ),
        .I5(oLEDDown),
        .O(\rLED[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rLED[2]_i_2 
       (.I0(\rFSM_Current[1]_i_1_n_0 ),
        .I1(\rFSM_Current[0]_i_1_n_0 ),
        .O(\rLED[2]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \rLED[3]_i_1 
       (.I0(iRst),
        .I1(i_Rst),
        .I2(\rFSM_Current[2]_i_1_n_0 ),
        .O(rLED));
  LUT6 #(
    .INIT(64'hEEEE4FFFEEEE4000)) 
    \rLED[3]_i_2 
       (.I0(\rLED[3]_i_3_n_0 ),
        .I1(cinst_n_2),
        .I2(Q[0]),
        .I3(\rLED[3]_i_5_n_0 ),
        .I4(\rLED[3]_i_6_n_0 ),
        .I5(oLEDUp),
        .O(\rLED[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hAEFFFFAE)) 
    \rLED[3]_i_3 
       (.I0(\rLED[3]_i_7_n_0 ),
        .I1(Q[1]),
        .I2(\rFSM_Current[1]_i_1_n_0 ),
        .I3(\rFSM_Current[0]_i_1_n_0 ),
        .I4(Q[0]),
        .O(\rLED[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rLED[3]_i_5 
       (.I0(Q[1]),
        .I1(Q[2]),
        .O(\rLED[3]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rLED[3]_i_6 
       (.I0(\rFSM_Current[1]_i_1_n_0 ),
        .I1(\rFSM_Current[0]_i_1_n_0 ),
        .O(\rLED[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h2020200020302131)) 
    \rLED[3]_i_7 
       (.I0(Q[2]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(iPushLeft),
        .I4(iPushRight),
        .I5(\rFSM_Current[1]_i_4_n_0 ),
        .O(\rLED[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rLED[3]_i_8 
       (.I0(oLEDUp),
        .I1(oLEDDown),
        .I2(Q[1]),
        .I3(oLEDLeft),
        .I4(Q[0]),
        .I5(oLEDRight),
        .O(\rLED[3]_i_8_n_0 ));
  FDRE \rLED_reg[0] 
       (.C(iClk),
        .CE(1'b1),
        .D(\rLED[0]_i_1_n_0 ),
        .Q(oLEDRight),
        .R(rLED));
  FDRE \rLED_reg[1] 
       (.C(iClk),
        .CE(1'b1),
        .D(\rLED[1]_i_1_n_0 ),
        .Q(oLEDLeft),
        .R(rLED));
  FDRE \rLED_reg[2] 
       (.C(iClk),
        .CE(1'b1),
        .D(\rLED[2]_i_1_n_0 ),
        .Q(oLEDDown),
        .R(rLED));
  FDRE \rLED_reg[3] 
       (.C(iClk),
        .CE(1'b1),
        .D(\rLED[3]_i_2_n_0 ),
        .Q(oLEDUp),
        .R(rLED));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h8C8F)) 
    \rShapeX[3]_i_1 
       (.I0(\rShapeX[7]_i_3_n_0 ),
        .I1(\rFSM_Current[0]_i_1_n_0 ),
        .I2(\rShapeX_reg[9]_0 [0]),
        .I3(\rShapeX[9]_i_8_n_0 ),
        .O(p_1_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hCC8B8BCC)) 
    \rShapeX[4]_i_1 
       (.I0(\rShapeX[7]_i_3_n_0 ),
        .I1(\rFSM_Current[0]_i_1_n_0 ),
        .I2(\rShapeX[9]_i_8_n_0 ),
        .I3(\rShapeX_reg[9]_0 [1]),
        .I4(\rShapeX_reg[9]_0 [0]),
        .O(p_1_in[4]));
  LUT6 #(
    .INIT(64'h0404044034070743)) 
    \rShapeX[5]_i_1 
       (.I0(\rShapeX[7]_i_3_n_0 ),
        .I1(\rFSM_Current[0]_i_1_n_0 ),
        .I2(\rShapeX_reg[9]_0 [2]),
        .I3(\rShapeX_reg[9]_0 [1]),
        .I4(\rShapeX_reg[9]_0 [0]),
        .I5(\rShapeX[9]_i_8_n_0 ),
        .O(p_1_in[5]));
  LUT6 #(
    .INIT(64'h8880222A8991766E)) 
    \rShapeX[6]_i_1 
       (.I0(\rFSM_Current[0]_i_1_n_0 ),
        .I1(\rShapeX_reg[9]_0 [2]),
        .I2(\rShapeX_reg[9]_0 [1]),
        .I3(\rShapeX_reg[9]_0 [0]),
        .I4(\rShapeX_reg[9]_0 [3]),
        .I5(\rShapeX[9]_i_8_n_0 ),
        .O(p_1_in[6]));
  LUT6 #(
    .INIT(64'h202010102F20101F)) 
    \rShapeX[7]_i_1 
       (.I0(\rShapeX[7]_i_2_n_0 ),
        .I1(\rShapeX[7]_i_3_n_0 ),
        .I2(\rFSM_Current[0]_i_1_n_0 ),
        .I3(\rShapeX[7]_i_4_n_0 ),
        .I4(\rShapeX_reg[9]_0 [4]),
        .I5(\rShapeX[9]_i_8_n_0 ),
        .O(p_1_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'hFEAA)) 
    \rShapeX[7]_i_2 
       (.I0(\rShapeX_reg[9]_0 [3]),
        .I1(\rShapeX_reg[9]_0 [0]),
        .I2(\rShapeX_reg[9]_0 [1]),
        .I3(\rShapeX_reg[9]_0 [2]),
        .O(\rShapeX[7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \rShapeX[7]_i_3 
       (.I0(\rShapeX_reg[9]_0 [6]),
        .I1(\rShapeX[8]_i_5_n_0 ),
        .I2(\rShapeX_reg[9]_0 [3]),
        .I3(\rShapeX_reg[9]_0 [4]),
        .I4(\rShapeX_reg[9]_0 [5]),
        .O(\rShapeX[7]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h07FF)) 
    \rShapeX[7]_i_4 
       (.I0(\rShapeX_reg[9]_0 [0]),
        .I1(\rShapeX_reg[9]_0 [1]),
        .I2(\rShapeX_reg[9]_0 [2]),
        .I3(\rShapeX_reg[9]_0 [3]),
        .O(\rShapeX[7]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h000000001EF0F0F0)) 
    \rShapeX[8]_i_2 
       (.I0(\rShapeX[8]_i_4_n_0 ),
        .I1(\rShapeX_reg[9]_0 [2]),
        .I2(\rShapeX_reg[9]_0 [5]),
        .I3(\rShapeX_reg[9]_0 [4]),
        .I4(\rShapeX_reg[9]_0 [3]),
        .I5(\rShapeX_reg[9]_0 [6]),
        .O(\rShapeX[8]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAA9AAA8)) 
    \rShapeX[8]_i_3 
       (.I0(\rShapeX_reg[9]_0 [5]),
        .I1(\rShapeX_reg[9]_0 [4]),
        .I2(\rShapeX_reg[9]_0 [3]),
        .I3(\rShapeX[8]_i_5_n_0 ),
        .I4(\rShapeX_reg[9]_0 [6]),
        .O(\rShapeX[8]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rShapeX[8]_i_4 
       (.I0(\rShapeX_reg[9]_0 [0]),
        .I1(\rShapeX_reg[9]_0 [1]),
        .O(\rShapeX[8]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \rShapeX[8]_i_5 
       (.I0(\rShapeX_reg[9]_0 [2]),
        .I1(\rShapeX_reg[9]_0 [1]),
        .I2(\rShapeX_reg[9]_0 [0]),
        .O(\rShapeX[8]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \rShapeX[9]_i_1 
       (.I0(i_Rst),
        .I1(iRst),
        .O(rFSM_Current0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \rShapeX[9]_i_15 
       (.I0(\rShapeX_reg[9]_0 [3]),
        .I1(\rShapeX_reg[9]_0 [4]),
        .I2(\rShapeX_reg[9]_0 [5]),
        .O(\rShapeX[9]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'h888844448BBB7444)) 
    \rShapeX[9]_i_3 
       (.I0(\rShapeX[9]_i_6_n_0 ),
        .I1(\rFSM_Current[0]_i_1_n_0 ),
        .I2(\rShapeX[9]_i_7_n_0 ),
        .I3(\rShapeX_reg[9]_0 [5]),
        .I4(\rShapeX_reg[9]_0 [6]),
        .I5(\rShapeX[9]_i_8_n_0 ),
        .O(p_1_in[9]));
  LUT6 #(
    .INIT(64'h0000000101050001)) 
    \rShapeX[9]_i_4 
       (.I0(\rFSM_Current[1]_i_4_n_0 ),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(iPushRight),
        .I4(Q[0]),
        .I5(iPushLeft),
        .O(\rShapeX[9]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFEFEFEFEFE)) 
    \rShapeX[9]_i_6 
       (.I0(\rShapeX_reg[9]_0 [5]),
        .I1(\rShapeX_reg[9]_0 [4]),
        .I2(\rShapeX_reg[9]_0 [3]),
        .I3(\rShapeX_reg[9]_0 [0]),
        .I4(\rShapeX_reg[9]_0 [1]),
        .I5(\rShapeX_reg[9]_0 [2]),
        .O(\rShapeX[9]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h88808080)) 
    \rShapeX[9]_i_7 
       (.I0(\rShapeX_reg[9]_0 [4]),
        .I1(\rShapeX_reg[9]_0 [3]),
        .I2(\rShapeX_reg[9]_0 [2]),
        .I3(\rShapeX_reg[9]_0 [1]),
        .I4(\rShapeX_reg[9]_0 [0]),
        .O(\rShapeX[9]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hA8888888)) 
    \rShapeX[9]_i_8 
       (.I0(\rShapeX_reg[9]_0 [6]),
        .I1(\rShapeX[9]_i_15_n_0 ),
        .I2(\rShapeX_reg[9]_0 [2]),
        .I3(\rShapeX_reg[9]_0 [1]),
        .I4(\rShapeX_reg[9]_0 [0]),
        .O(\rShapeX[9]_i_8_n_0 ));
  FDRE \rShapeX_reg[3] 
       (.C(iClk),
        .CE(cinst_n_1),
        .D(p_1_in[3]),
        .Q(\rShapeX_reg[9]_0 [0]),
        .R(rFSM_Current0));
  FDRE \rShapeX_reg[4] 
       (.C(iClk),
        .CE(cinst_n_1),
        .D(p_1_in[4]),
        .Q(\rShapeX_reg[9]_0 [1]),
        .R(rFSM_Current0));
  FDRE \rShapeX_reg[5] 
       (.C(iClk),
        .CE(cinst_n_1),
        .D(p_1_in[5]),
        .Q(\rShapeX_reg[9]_0 [2]),
        .R(rFSM_Current0));
  FDSE \rShapeX_reg[6] 
       (.C(iClk),
        .CE(cinst_n_1),
        .D(p_1_in[6]),
        .Q(\rShapeX_reg[9]_0 [3]),
        .S(rFSM_Current0));
  FDRE \rShapeX_reg[7] 
       (.C(iClk),
        .CE(cinst_n_1),
        .D(p_1_in[7]),
        .Q(\rShapeX_reg[9]_0 [4]),
        .R(rFSM_Current0));
  FDSE \rShapeX_reg[8] 
       (.C(iClk),
        .CE(cinst_n_1),
        .D(p_1_in[8]),
        .Q(\rShapeX_reg[9]_0 [5]),
        .S(rFSM_Current0));
  MUXF7 \rShapeX_reg[8]_i_1 
       (.I0(\rShapeX[8]_i_2_n_0 ),
        .I1(\rShapeX[8]_i_3_n_0 ),
        .O(p_1_in[8]),
        .S(\rFSM_Current[0]_i_1_n_0 ));
  FDRE \rShapeX_reg[9] 
       (.C(iClk),
        .CE(cinst_n_1),
        .D(p_1_in[9]),
        .Q(\rShapeX_reg[9]_0 [6]),
        .R(rFSM_Current0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h44CF)) 
    \rShapeY[3]_i_1 
       (.I0(\rShapeY[5]_i_2_n_0 ),
        .I1(\rFSM_Current[0]_i_1_n_0 ),
        .I2(\rShapeY[5]_i_3_n_0 ),
        .I3(\rShapeY_reg[8]_0 [0]),
        .O(\rShapeY[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hCC4747CC)) 
    \rShapeY[4]_i_1 
       (.I0(\rShapeY[5]_i_2_n_0 ),
        .I1(\rFSM_Current[0]_i_1_n_0 ),
        .I2(\rShapeY[5]_i_3_n_0 ),
        .I3(\rShapeY_reg[8]_0 [1]),
        .I4(\rShapeY_reg[8]_0 [0]),
        .O(\rShapeY[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h474444CCCCCFCF47)) 
    \rShapeY[5]_i_1 
       (.I0(\rShapeY[5]_i_2_n_0 ),
        .I1(\rFSM_Current[0]_i_1_n_0 ),
        .I2(\rShapeY[5]_i_3_n_0 ),
        .I3(\rShapeY_reg[8]_0 [0]),
        .I4(\rShapeY_reg[8]_0 [1]),
        .I5(\rShapeY_reg[8]_0 [2]),
        .O(\rShapeY[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFEEEEE)) 
    \rShapeY[5]_i_2 
       (.I0(\rShapeY_reg[8]_0 [5]),
        .I1(\rShapeY_reg[8]_0 [3]),
        .I2(\rShapeY_reg[8]_0 [0]),
        .I3(\rShapeY_reg[8]_0 [1]),
        .I4(\rShapeY_reg[8]_0 [2]),
        .I5(\rShapeY_reg[8]_0 [4]),
        .O(\rShapeY[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8888888088808880)) 
    \rShapeY[5]_i_3 
       (.I0(\rShapeY_reg[8]_0 [4]),
        .I1(\rShapeY_reg[8]_0 [5]),
        .I2(\rShapeY_reg[8]_0 [3]),
        .I3(\rShapeY_reg[8]_0 [2]),
        .I4(\rShapeY_reg[8]_0 [1]),
        .I5(\rShapeY_reg[8]_0 [0]),
        .O(\rShapeY[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8BBB888844404773)) 
    \rShapeY[6]_i_1 
       (.I0(\rShapeY[6]_i_2_n_0 ),
        .I1(\rFSM_Current[0]_i_1_n_0 ),
        .I2(\rShapeY_reg[8]_0 [5]),
        .I3(\rShapeY_reg[8]_0 [4]),
        .I4(\rShapeY[8]_i_4_n_0 ),
        .I5(\rShapeY_reg[8]_0 [3]),
        .O(\rShapeY[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \rShapeY[6]_i_2 
       (.I0(\rShapeY_reg[8]_0 [2]),
        .I1(\rShapeY_reg[8]_0 [1]),
        .I2(\rShapeY_reg[8]_0 [0]),
        .O(\rShapeY[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8B88BB8B44774444)) 
    \rShapeY[7]_i_1 
       (.I0(\rShapeY[7]_i_2_n_0 ),
        .I1(\rFSM_Current[0]_i_1_n_0 ),
        .I2(\rShapeY_reg[8]_0 [5]),
        .I3(\rShapeY[8]_i_4_n_0 ),
        .I4(\rShapeY_reg[8]_0 [3]),
        .I5(\rShapeY_reg[8]_0 [4]),
        .O(\rShapeY[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hFEAA)) 
    \rShapeY[7]_i_2 
       (.I0(\rShapeY_reg[8]_0 [3]),
        .I1(\rShapeY_reg[8]_0 [0]),
        .I2(\rShapeY_reg[8]_0 [1]),
        .I3(\rShapeY_reg[8]_0 [2]),
        .O(\rShapeY[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8BBB8B8B44447444)) 
    \rShapeY[8]_i_2 
       (.I0(\rShapeY[8]_i_3_n_0 ),
        .I1(\rFSM_Current[0]_i_1_n_0 ),
        .I2(\rShapeY_reg[8]_0 [4]),
        .I3(\rShapeY_reg[8]_0 [3]),
        .I4(\rShapeY[8]_i_4_n_0 ),
        .I5(\rShapeY_reg[8]_0 [5]),
        .O(\rShapeY[8]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hFFFFEEEA)) 
    \rShapeY[8]_i_3 
       (.I0(\rShapeY_reg[8]_0 [4]),
        .I1(\rShapeY_reg[8]_0 [2]),
        .I2(\rShapeY_reg[8]_0 [1]),
        .I3(\rShapeY_reg[8]_0 [0]),
        .I4(\rShapeY_reg[8]_0 [3]),
        .O(\rShapeY[8]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h15)) 
    \rShapeY[8]_i_4 
       (.I0(\rShapeY_reg[8]_0 [2]),
        .I1(\rShapeY_reg[8]_0 [1]),
        .I2(\rShapeY_reg[8]_0 [0]),
        .O(\rShapeY[8]_i_4_n_0 ));
  FDRE \rShapeY_reg[3] 
       (.C(iClk),
        .CE(cinst_n_0),
        .D(\rShapeY[3]_i_1_n_0 ),
        .Q(\rShapeY_reg[8]_0 [0]),
        .R(rFSM_Current0));
  FDSE \rShapeY_reg[4] 
       (.C(iClk),
        .CE(cinst_n_0),
        .D(\rShapeY[4]_i_1_n_0 ),
        .Q(\rShapeY_reg[8]_0 [1]),
        .S(rFSM_Current0));
  FDSE \rShapeY_reg[5] 
       (.C(iClk),
        .CE(cinst_n_0),
        .D(\rShapeY[5]_i_1_n_0 ),
        .Q(\rShapeY_reg[8]_0 [2]),
        .S(rFSM_Current0));
  FDSE \rShapeY_reg[6] 
       (.C(iClk),
        .CE(cinst_n_0),
        .D(\rShapeY[6]_i_1_n_0 ),
        .Q(\rShapeY_reg[8]_0 [3]),
        .S(rFSM_Current0));
  FDSE \rShapeY_reg[7] 
       (.C(iClk),
        .CE(cinst_n_0),
        .D(\rShapeY[7]_i_1_n_0 ),
        .Q(\rShapeY_reg[8]_0 [4]),
        .S(rFSM_Current0));
  FDRE \rShapeY_reg[8] 
       (.C(iClk),
        .CE(cinst_n_0),
        .D(\rShapeY[8]_i_2_n_0 ),
        .Q(\rShapeY_reg[8]_0 [5]),
        .R(rFSM_Current0));
  LUT2 #(
    .INIT(4'hE)) 
    w_Rst_i_1
       (.I0(\rFSM_Current[2]_i_1_n_0 ),
        .I1(\rLED[3]_i_3_n_0 ),
        .O(w_Rst_i_1_n_0));
  FDSE w_Rst_reg
       (.C(iClk),
        .CE(1'b1),
        .D(w_Rst_i_1_n_0),
        .Q(w_Rst),
        .S(rFSM_Current0));
endmodule

(* ORIG_REF_NAME = "counter" *) 
module design_1_FSM_screen_0_0_counter
   (E,
    \rFSM_Current_reg[1] ,
    \rLED_reg[3] ,
    iClk,
    \rShapeY_reg[3] ,
    Q,
    \rShapeY_reg[3]_0 ,
    \rShapeX_reg[3] ,
    w_Rst,
    iRst,
    \rLED_reg[0] );
  output [0:0]E;
  output [0:0]\rFSM_Current_reg[1] ;
  output \rLED_reg[3] ;
  input iClk;
  input \rShapeY_reg[3] ;
  input [1:0]Q;
  input \rShapeY_reg[3]_0 ;
  input \rShapeX_reg[3] ;
  input w_Rst;
  input iRst;
  input \rLED_reg[0] ;

  wire [0:0]E;
  wire [1:0]Q;
  wire iClk;
  wire iRst;
  wire [0:0]\rFSM_Current_reg[1] ;
  wire \rLED_reg[0] ;
  wire \rLED_reg[3] ;
  wire \rShapeX[9]_i_10_n_0 ;
  wire \rShapeX[9]_i_11_n_0 ;
  wire \rShapeX[9]_i_12_n_0 ;
  wire \rShapeX[9]_i_13_n_0 ;
  wire \rShapeX[9]_i_14_n_0 ;
  wire \rShapeX[9]_i_5_n_0 ;
  wire \rShapeX[9]_i_9_n_0 ;
  wire \rShapeX_reg[3] ;
  wire \rShapeY_reg[3] ;
  wire \rShapeY_reg[3]_0 ;
  wire \r_currentNum[0]_i_1_n_0 ;
  wire \r_currentNum[0]_i_3_n_0 ;
  wire \r_currentNum_reg[0]_i_2_n_0 ;
  wire \r_currentNum_reg[0]_i_2_n_1 ;
  wire \r_currentNum_reg[0]_i_2_n_2 ;
  wire \r_currentNum_reg[0]_i_2_n_3 ;
  wire \r_currentNum_reg[0]_i_2_n_4 ;
  wire \r_currentNum_reg[0]_i_2_n_5 ;
  wire \r_currentNum_reg[0]_i_2_n_6 ;
  wire \r_currentNum_reg[0]_i_2_n_7 ;
  wire \r_currentNum_reg[12]_i_1_n_0 ;
  wire \r_currentNum_reg[12]_i_1_n_1 ;
  wire \r_currentNum_reg[12]_i_1_n_2 ;
  wire \r_currentNum_reg[12]_i_1_n_3 ;
  wire \r_currentNum_reg[12]_i_1_n_4 ;
  wire \r_currentNum_reg[12]_i_1_n_5 ;
  wire \r_currentNum_reg[12]_i_1_n_6 ;
  wire \r_currentNum_reg[12]_i_1_n_7 ;
  wire \r_currentNum_reg[16]_i_1_n_0 ;
  wire \r_currentNum_reg[16]_i_1_n_1 ;
  wire \r_currentNum_reg[16]_i_1_n_2 ;
  wire \r_currentNum_reg[16]_i_1_n_3 ;
  wire \r_currentNum_reg[16]_i_1_n_4 ;
  wire \r_currentNum_reg[16]_i_1_n_5 ;
  wire \r_currentNum_reg[16]_i_1_n_6 ;
  wire \r_currentNum_reg[16]_i_1_n_7 ;
  wire \r_currentNum_reg[20]_i_1_n_0 ;
  wire \r_currentNum_reg[20]_i_1_n_1 ;
  wire \r_currentNum_reg[20]_i_1_n_2 ;
  wire \r_currentNum_reg[20]_i_1_n_3 ;
  wire \r_currentNum_reg[20]_i_1_n_4 ;
  wire \r_currentNum_reg[20]_i_1_n_5 ;
  wire \r_currentNum_reg[20]_i_1_n_6 ;
  wire \r_currentNum_reg[20]_i_1_n_7 ;
  wire \r_currentNum_reg[24]_i_1_n_7 ;
  wire \r_currentNum_reg[4]_i_1_n_0 ;
  wire \r_currentNum_reg[4]_i_1_n_1 ;
  wire \r_currentNum_reg[4]_i_1_n_2 ;
  wire \r_currentNum_reg[4]_i_1_n_3 ;
  wire \r_currentNum_reg[4]_i_1_n_4 ;
  wire \r_currentNum_reg[4]_i_1_n_5 ;
  wire \r_currentNum_reg[4]_i_1_n_6 ;
  wire \r_currentNum_reg[4]_i_1_n_7 ;
  wire \r_currentNum_reg[8]_i_1_n_0 ;
  wire \r_currentNum_reg[8]_i_1_n_1 ;
  wire \r_currentNum_reg[8]_i_1_n_2 ;
  wire \r_currentNum_reg[8]_i_1_n_3 ;
  wire \r_currentNum_reg[8]_i_1_n_4 ;
  wire \r_currentNum_reg[8]_i_1_n_5 ;
  wire \r_currentNum_reg[8]_i_1_n_6 ;
  wire \r_currentNum_reg[8]_i_1_n_7 ;
  wire w_Rst;
  wire [24:0]w_cntout;
  wire [3:0]\NLW_r_currentNum_reg[24]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_r_currentNum_reg[24]_i_1_O_UNCONNECTED ;

  LUT2 #(
    .INIT(4'h6)) 
    \rLED[3]_i_4 
       (.I0(\rLED_reg[0] ),
        .I1(\rShapeX[9]_i_5_n_0 ),
        .O(\rLED_reg[3] ));
  LUT4 #(
    .INIT(16'hFF7F)) 
    \rShapeX[9]_i_10 
       (.I0(w_cntout[16]),
        .I1(w_cntout[0]),
        .I2(w_cntout[11]),
        .I3(w_cntout[17]),
        .O(\rShapeX[9]_i_10_n_0 ));
  LUT3 #(
    .INIT(8'hDF)) 
    \rShapeX[9]_i_11 
       (.I0(w_cntout[20]),
        .I1(w_cntout[10]),
        .I2(w_cntout[2]),
        .O(\rShapeX[9]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'hFF7F)) 
    \rShapeX[9]_i_12 
       (.I0(w_cntout[13]),
        .I1(w_cntout[14]),
        .I2(w_cntout[1]),
        .I3(w_cntout[6]),
        .O(\rShapeX[9]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'hDFFF)) 
    \rShapeX[9]_i_13 
       (.I0(w_cntout[22]),
        .I1(w_cntout[23]),
        .I2(w_cntout[24]),
        .I3(w_cntout[5]),
        .O(\rShapeX[9]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF7FFFFFFFFFF)) 
    \rShapeX[9]_i_14 
       (.I0(w_cntout[3]),
        .I1(w_cntout[19]),
        .I2(w_cntout[7]),
        .I3(w_cntout[21]),
        .I4(w_cntout[15]),
        .I5(w_cntout[4]),
        .O(\rShapeX[9]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h0000000044444454)) 
    \rShapeX[9]_i_2 
       (.I0(\rShapeY_reg[3] ),
        .I1(\rShapeY_reg[3]_0 ),
        .I2(\rShapeX[9]_i_5_n_0 ),
        .I3(Q[0]),
        .I4(Q[1]),
        .I5(\rShapeX_reg[3] ),
        .O(\rFSM_Current_reg[1] ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \rShapeX[9]_i_5 
       (.I0(\rShapeX[9]_i_9_n_0 ),
        .I1(\rShapeX[9]_i_10_n_0 ),
        .I2(\rShapeX[9]_i_11_n_0 ),
        .I3(\rShapeX[9]_i_12_n_0 ),
        .I4(\rShapeX[9]_i_13_n_0 ),
        .I5(\rShapeX[9]_i_14_n_0 ),
        .O(\rShapeX[9]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hFFF7)) 
    \rShapeX[9]_i_9 
       (.I0(w_cntout[18]),
        .I1(w_cntout[12]),
        .I2(w_cntout[9]),
        .I3(w_cntout[8]),
        .O(\rShapeX[9]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAABAAA)) 
    \rShapeY[8]_i_1 
       (.I0(\rShapeY_reg[3] ),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(\rShapeX[9]_i_5_n_0 ),
        .I4(\rShapeY_reg[3]_0 ),
        .O(E));
  LUT3 #(
    .INIT(8'hFE)) 
    \r_currentNum[0]_i_1 
       (.I0(\rShapeX[9]_i_5_n_0 ),
        .I1(w_Rst),
        .I2(iRst),
        .O(\r_currentNum[0]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \r_currentNum[0]_i_3 
       (.I0(w_cntout[0]),
        .O(\r_currentNum[0]_i_3_n_0 ));
  FDRE \r_currentNum_reg[0] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[0]_i_2_n_7 ),
        .Q(w_cntout[0]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \r_currentNum_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\r_currentNum_reg[0]_i_2_n_0 ,\r_currentNum_reg[0]_i_2_n_1 ,\r_currentNum_reg[0]_i_2_n_2 ,\r_currentNum_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\r_currentNum_reg[0]_i_2_n_4 ,\r_currentNum_reg[0]_i_2_n_5 ,\r_currentNum_reg[0]_i_2_n_6 ,\r_currentNum_reg[0]_i_2_n_7 }),
        .S({w_cntout[3:1],\r_currentNum[0]_i_3_n_0 }));
  FDRE \r_currentNum_reg[10] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[8]_i_1_n_5 ),
        .Q(w_cntout[10]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[11] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[8]_i_1_n_4 ),
        .Q(w_cntout[11]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[12] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[12]_i_1_n_7 ),
        .Q(w_cntout[12]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \r_currentNum_reg[12]_i_1 
       (.CI(\r_currentNum_reg[8]_i_1_n_0 ),
        .CO({\r_currentNum_reg[12]_i_1_n_0 ,\r_currentNum_reg[12]_i_1_n_1 ,\r_currentNum_reg[12]_i_1_n_2 ,\r_currentNum_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\r_currentNum_reg[12]_i_1_n_4 ,\r_currentNum_reg[12]_i_1_n_5 ,\r_currentNum_reg[12]_i_1_n_6 ,\r_currentNum_reg[12]_i_1_n_7 }),
        .S(w_cntout[15:12]));
  FDRE \r_currentNum_reg[13] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[12]_i_1_n_6 ),
        .Q(w_cntout[13]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[14] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[12]_i_1_n_5 ),
        .Q(w_cntout[14]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[15] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[12]_i_1_n_4 ),
        .Q(w_cntout[15]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[16] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[16]_i_1_n_7 ),
        .Q(w_cntout[16]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \r_currentNum_reg[16]_i_1 
       (.CI(\r_currentNum_reg[12]_i_1_n_0 ),
        .CO({\r_currentNum_reg[16]_i_1_n_0 ,\r_currentNum_reg[16]_i_1_n_1 ,\r_currentNum_reg[16]_i_1_n_2 ,\r_currentNum_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\r_currentNum_reg[16]_i_1_n_4 ,\r_currentNum_reg[16]_i_1_n_5 ,\r_currentNum_reg[16]_i_1_n_6 ,\r_currentNum_reg[16]_i_1_n_7 }),
        .S(w_cntout[19:16]));
  FDRE \r_currentNum_reg[17] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[16]_i_1_n_6 ),
        .Q(w_cntout[17]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[18] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[16]_i_1_n_5 ),
        .Q(w_cntout[18]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[19] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[16]_i_1_n_4 ),
        .Q(w_cntout[19]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[1] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[0]_i_2_n_6 ),
        .Q(w_cntout[1]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[20] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[20]_i_1_n_7 ),
        .Q(w_cntout[20]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \r_currentNum_reg[20]_i_1 
       (.CI(\r_currentNum_reg[16]_i_1_n_0 ),
        .CO({\r_currentNum_reg[20]_i_1_n_0 ,\r_currentNum_reg[20]_i_1_n_1 ,\r_currentNum_reg[20]_i_1_n_2 ,\r_currentNum_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\r_currentNum_reg[20]_i_1_n_4 ,\r_currentNum_reg[20]_i_1_n_5 ,\r_currentNum_reg[20]_i_1_n_6 ,\r_currentNum_reg[20]_i_1_n_7 }),
        .S(w_cntout[23:20]));
  FDRE \r_currentNum_reg[21] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[20]_i_1_n_6 ),
        .Q(w_cntout[21]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[22] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[20]_i_1_n_5 ),
        .Q(w_cntout[22]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[23] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[20]_i_1_n_4 ),
        .Q(w_cntout[23]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[24] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[24]_i_1_n_7 ),
        .Q(w_cntout[24]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \r_currentNum_reg[24]_i_1 
       (.CI(\r_currentNum_reg[20]_i_1_n_0 ),
        .CO(\NLW_r_currentNum_reg[24]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_r_currentNum_reg[24]_i_1_O_UNCONNECTED [3:1],\r_currentNum_reg[24]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,w_cntout[24]}));
  FDRE \r_currentNum_reg[2] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[0]_i_2_n_5 ),
        .Q(w_cntout[2]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[3] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[0]_i_2_n_4 ),
        .Q(w_cntout[3]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[4] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[4]_i_1_n_7 ),
        .Q(w_cntout[4]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \r_currentNum_reg[4]_i_1 
       (.CI(\r_currentNum_reg[0]_i_2_n_0 ),
        .CO({\r_currentNum_reg[4]_i_1_n_0 ,\r_currentNum_reg[4]_i_1_n_1 ,\r_currentNum_reg[4]_i_1_n_2 ,\r_currentNum_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\r_currentNum_reg[4]_i_1_n_4 ,\r_currentNum_reg[4]_i_1_n_5 ,\r_currentNum_reg[4]_i_1_n_6 ,\r_currentNum_reg[4]_i_1_n_7 }),
        .S(w_cntout[7:4]));
  FDRE \r_currentNum_reg[5] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[4]_i_1_n_6 ),
        .Q(w_cntout[5]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[6] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[4]_i_1_n_5 ),
        .Q(w_cntout[6]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[7] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[4]_i_1_n_4 ),
        .Q(w_cntout[7]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  FDRE \r_currentNum_reg[8] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[8]_i_1_n_7 ),
        .Q(w_cntout[8]),
        .R(\r_currentNum[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \r_currentNum_reg[8]_i_1 
       (.CI(\r_currentNum_reg[4]_i_1_n_0 ),
        .CO({\r_currentNum_reg[8]_i_1_n_0 ,\r_currentNum_reg[8]_i_1_n_1 ,\r_currentNum_reg[8]_i_1_n_2 ,\r_currentNum_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\r_currentNum_reg[8]_i_1_n_4 ,\r_currentNum_reg[8]_i_1_n_5 ,\r_currentNum_reg[8]_i_1_n_6 ,\r_currentNum_reg[8]_i_1_n_7 }),
        .S(w_cntout[11:8]));
  FDRE \r_currentNum_reg[9] 
       (.C(iClk),
        .CE(1'b1),
        .D(\r_currentNum_reg[8]_i_1_n_6 ),
        .Q(w_cntout[9]),
        .R(\r_currentNum[0]_i_1_n_0 ));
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
