`timescale 1ns / 1ps

module tb_FSM_screen();
    
    reg iClk;
    reg iRst;
    reg iPushUp, iPushDown, iPushLeft, iPushRight;
    
    wire oLEDUp, oLEDDown, oLEDLeft, oLEDRight;
    
    wire [9:0] oShapeX,oShapeY;
    wire [5:0] oShapeSize;
    
    FSM_screen#(.CLK_FREQ(5)) inst (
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
        .oShapeSize(oShapeSize)
    );
    
    always #5 iClk = ~iClk;//use 10ns period to test
    
    initial begin
        iClk = 0;//init value of clock
        iRst = 1;//reset is set
        iPushUp = 0;
        iPushDown = 0;
        iPushLeft = 0;
        iPushRight = 0;
        
        #20;
        iRst = 0;//release reset
        #10;
        
        $display("Down button is pressed");
        iPushDown = 1;
        #100;  
        iPushDown = 0;
        #20;
        
        $display("Down button is pressed");
        iPushDown = 1;
        #100;  
        iPushDown = 0;
        #20;
        
        $display("Down button is pressed");
        iPushDown = 1;
        #100;  
        iPushDown = 0;
        #20;
        
        $display("Up button is pressed");
        iPushUp = 1;
        #500; //wait for 10 periods
        iPushUp = 0;
        #20;
        
        $display("Down button is pressed");
        iPushDown = 1;
        #100;  
        iPushDown = 0;
        #20;
        
        // 测试用例3：按下左键
        $display("Left button is pressed");
        iPushLeft = 1;
        #100;
        iPushLeft = 0;
        #20;
        
        // 测试用例4：按下右键
        $display("Left button is pressed");
        iPushRight = 1;
        #100;
        iPushRight = 0;
        #20;
        
        $display("Up and Down button are pressed");
        iPushUp = 1;
        iPushDown = 1;//Down button has a higher priority, so output should be LED1
        #100;
        iPushUp = 0;
        iPushDown = 0;
        #20;
        
        $display("Up button is pressed");
        iPushUp = 1;
        #100; //wait for 10 periods
        iPushUp = 0;
        #20;
        
        $display("over");
        $finish;
    end
    
    
endmodule