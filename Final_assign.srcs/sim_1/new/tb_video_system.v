`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/20 21:39:26
// Design Name: 
// Module Name: tb_video_system
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_video_system();

    reg iClk;
    reg iRst;

    wire [9:0] CountH;
    wire [9:0] CountV;
    wire oHs, oVs;

    reg iPushUp, iPushDown, iPushLeft, iPushRight;
    
    wire [9:0] oShapeX, oShapeY;
    wire [5:0] oShapeSize;
    wire [3:0] FSM_current;
    wire oLEDUp, oLEDDown, oLEDLeft, oLEDRight;
    
    wire [7:0] oGreen, oBlue, oRed;
    wire oActive;
    
    reg [31:0] clock_count;
    
    video_timings #(
        .WIDTH(640),
        .H_FP(16),
        .H_PW(96),
        .H_BP(48),
        .HEIGHT(480),
        .V_FP(10),
        .V_PW(2),
        .V_BP(33)
    ) timings_inst (
        .iClk(iClk),
        .iRst(iRst),
        .oCountH(CountH),
        .oCountV(CountV),
        .oHs(oHs),
        .oVs(oVs)
    );
    
    FSM_screen #(
        .CLK_FREQ(50), 
        .X_INIT(320),
        .Y_INIT(240),
        .SIZE1(40),
        .STEP(40),
        .WIDTH(640),
        .HEIGHT(480)
    ) fsm_inst (
        .iClk(iClk),
        .iRst(iRst),
        .iPushUp(iPushUp),
        .iPushDown(iPushDown),
        .iPushLeft(iPushLeft),
        .iPushRight(iPushRight),
        .oLEDUp(oLEDUp),
        .oLEDDown(oLEDDown),
        .oLEDLeft(oLEDLeft),
        .oLEDRight(oLEDRight),
        .oShapeX(oShapeX),
        .oShapeY(oShapeY),
        .oShapeSize(oShapeSize),
        .FSM_current(FSM_current)
    );
    
    video_pattern #(
        .WIDTH(640),
        .HEIGHT(480),
        .X_INIT(320),
        .Y_INIT(240),
        .SIZE1(40)
    ) video_inst (
        .iClk(iClk),
        .iRst(iRst),
        .CountH(CountH),
        .CountV(CountV),
        .oShapeX(oShapeX),
        .oShapeY(oShapeY),
        .oShapeSize(oShapeSize),
        .FSM_current(FSM_current),
        .oGreen(oGreen),
        .oBlue(oBlue),
        .oRed(oRed),
        .oActive(oActive)
    );
    
    always #20 iClk = ~iClk;
    
    // Clock counter for test control
    always @(posedge iClk) begin
        if (iRst) begin
            clock_count <= 0;
        end else begin
            clock_count <= clock_count + 1;
        end
    end
    
    
    task test_move_right;
        begin

            iPushRight = 1;
            #500;  
            iPushRight = 0;
            #200;
        end
    endtask
    
    task test_move_down;
        begin
            iPushDown = 1;
            #500;
            iPushDown = 0;
            #200;
        end
    endtask
    
    task test_move_left;
        begin
            iPushLeft = 1;
            #500;  
            iPushLeft = 0;
            #200;
        end
    endtask
    
    task test_move_up;
        begin
            iPushUp = 1;
            #500;
            iPushUp = 0;
            #200;
        end
    endtask
  
    initial begin
        iClk = 0;
        iRst = 1;
        iPushUp = 0; iPushDown = 0; iPushLeft = 0; iPushRight = 0;
        clock_count = 0;

        #100;
        iRst = 0;
        #100;
        
        //test_move_right();
        //test_move_down();
        test_move_up();
        test_move_left();
        test_move_up();
        test_move_left();
        test_move_up();
        test_move_left();
        test_move_up();
        test_move_left();
        test_move_up();
        test_move_left();
        test_move_up();
        test_move_left();
        #15000
        test_move_down();
        
        #5000;
        
        
        $finish;
    end
    

endmodule