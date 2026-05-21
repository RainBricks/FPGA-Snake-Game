`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/03 14:21:13
// Design Name: 
// Module Name: LED_toggling_FSM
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


module FSM_screen#(
parameter CLK_FREQ = 25_000_000,
parameter X_INIT = 320,
parameter Y_INIT = 240,
parameter SIZE1 = 40,
parameter STEP = 40,

parameter WIDTH = 640,
parameter H_FP = 16,
parameter H_PW = 96,
parameter H_BP = 48,
parameter H_TOT = WIDTH + H_FP + H_PW + H_BP,
parameter H_bits = $clog2(H_TOT),

parameter HEIGHT = 480,
parameter V_FP = 10,
parameter V_PW = 2,
parameter V_BP = 33,
parameter V_TOT = HEIGHT + V_FP + V_PW + V_BP,
parameter V_bits = $clog2(V_TOT)
)
(
input wire iClk,iRst,i_Rst,
input wire iPushUp,iPushDown,iPushLeft,iPushRight,
output wire oLEDUp,oLEDDown,oLEDLeft,oLEDRight,
output wire [9:0] oShapeX,oShapeY,
//output wire [5:0] oShapeSize,
output wire [3:0] FSM_current,
output wire [3:0] FSM_last
    );
    
    localparam N = $clog2(CLK_FREQ);         
    localparam idle = 5;
    localparam right = 0;//right
    localparam left = 1;//left
    localparam down = 2;//down
    localparam up = 3;//up
    
    wire [N-1:0] w_cntout;
    wire [3:0] iButton;
    wire oW;
    
    reg w_Rst; 
    reg [3:0] rFSM_Current,wFSM_Next;
    reg [3:0] rFSM_Last;
    reg [3:0] rLED;
    reg [9:0] rShapeX,rShapeY;
    //reg [5:0] rShapeSize;


    counter#(.LIM(CLK_FREQ))
    cinst    (.iRst(iRst),.iClk(iClk),.w_Rst(w_Rst),.oQ(w_cntout));

    assign oW = (w_cntout == CLK_FREQ - 1)?1:0;
    
    assign iButton = {iPushUp,iPushDown,iPushLeft,iPushRight};
    
    assign oLEDUp = rLED[3];
    assign oLEDDown = rLED[2];
    assign oLEDLeft = rLED[1];
    assign oLEDRight = rLED[0];
    
    assign oShapeX = rShapeX;
    assign oShapeY = rShapeY;
    //assign oShapeSize = rShapeSize;
    
    assign FSM_current = rFSM_Current;
    assign FSM_last = rFSM_Last;
    
    always@(posedge iClk)
    begin
        if(iRst || i_Rst)
        begin
            rFSM_Current <= idle;
            rFSM_Last <= idle;
        end
        else
        begin
            rFSM_Last <= rFSM_Current;
            rFSM_Current <= wFSM_Next;//update currentstate
        end
    end

    always@(*)
    begin
        case(rFSM_Current)//update nextstate
            idle: if(iButton == 4'b0)
                    begin
                        wFSM_Next = idle;//if no input, next state will be idle
                    end
                  else
                  begin
                        wFSM_Next = iButton[0]?right:(iButton[1]?left:(iButton[2]?down:(iButton[3]?up:idle)));//if a button is pressed, go to corresponding state
                  end
            right: if(iButton[0] == 1'b1 || iButton == 4'b0)//if button is still held or no other input
                    begin
                        wFSM_Next = right;//stay the same
                    end
                    else 
                    begin
                        wFSM_Next = iButton[2]?down:(iButton[3]?up:right);//if state changed, go to next state, we are at right state, so we can't go to left state
                    end
            left: if(iButton[1] == 1'b1 || iButton == 4'b0)
                    begin
                        wFSM_Next = left;
                    end
                    else 
                    begin
                        wFSM_Next = iButton[2]?down:(iButton[3]?up:left);
                    end
            down: if(iButton[2] == 1'b1 || iButton == 4'b0)
                    begin
                        wFSM_Next = down;
                    end
                    else 
                    begin
                        wFSM_Next = iButton[0]?right:(iButton[1]?left:down);
                    end  
            up: if(iButton[3] == 1'b1 || iButton == 4'b0)
                    begin
                        wFSM_Next = up;
                    end
                    else 
                    begin
                        wFSM_Next = iButton[0]?right:(iButton[1]?left:up);
                    end                                        
            default:
                begin
                    wFSM_Next = idle;
                end
        endcase
    end
    
    always@(posedge iClk)//update FSM output
    begin
        if(iRst || i_Rst)
            w_Rst <= 1;//disable
        else
        begin
            if(wFSM_Next == rFSM_Current && wFSM_Next != idle)//next state is same with current state and it's not idle
                w_Rst <= 0;//enable counter
            else
                w_Rst <= 1;//disable
        end
    end
    
    always@(posedge iClk)//update output
    begin
        if(iRst || i_Rst)
        begin
            rLED <= 4'b0;
            rShapeX <= X_INIT;
            rShapeY <= Y_INIT;
            //rShapeSize <= SIZE1;
        end
        else
        begin
            if(wFSM_Next == idle)
            begin
                rLED <= 4'b0;//if next state is idle then reset the LED
            end
            else
            begin
                if(wFSM_Next == rFSM_Current)//if next state is the same with current state and it's not idle, we are toggling
                begin
                    if(oW == 1'b1)
                    begin
                        rLED[rFSM_Current] <= ~rLED[rFSM_Current];//if output of counter is high then flip
                        case(rFSM_Current)//update position
                            up:
                            begin
                                if(rShapeY >= STEP)rShapeY <= rShapeY - STEP;
                                else rShapeY <= (HEIGHT - SIZE1);
                            end
                            down:
                            begin
                                if(rShapeY <= (HEIGHT - SIZE1 - STEP))rShapeY <= rShapeY + STEP;
                                else rShapeY <= 0;
                            end
                            left:
                            begin
                                if(rShapeX >= STEP)rShapeX <= rShapeX - STEP;
                                else rShapeX <= (WIDTH - SIZE1);
                            end
                            right:
                            begin
                                if(rShapeX <= (WIDTH - SIZE1 - STEP))rShapeX <= rShapeX + STEP;
                                else rShapeX <= 0;
                            end
                            default:
                            begin
                                rShapeX <= rShapeX;
                                rShapeY <= rShapeY;
                            end
                        endcase
                    end
                    else rLED[rFSM_Current] <= rLED[rFSM_Current];//if not then remains current state
                end
                else
                begin
                    rLED[rFSM_Current] <= 1'b0;//if next state is not same with current state and not idle then we're changing button, so first reset all LED
                    rLED[wFSM_Next] <= 1'b1;//the current pressing button's LED is set to high
                    case(wFSM_Next)
                        up:
                            begin
                                if(rShapeY >= STEP)rShapeY <= rShapeY - STEP;
                                else rShapeY <= (HEIGHT - SIZE1);
                            end
                        down:
                            begin
                                if(rShapeY <= (HEIGHT - SIZE1 - STEP))rShapeY <= rShapeY + STEP;
                                else rShapeY <= 0;
                            end
                        left:
                            begin
                                if(rShapeX >= STEP)rShapeX <= rShapeX - STEP;
                                else rShapeX <= (WIDTH - SIZE1);
                            end
                        right:
                            begin
                                if(rShapeX <= (WIDTH - SIZE1 - STEP))rShapeX <= rShapeX + STEP;
                                else rShapeX <= 0;
                            end
                        default:
                            begin
                                rShapeX <= rShapeX;
                                rShapeY <= rShapeY;
                            end
                    endcase
                end
            end
        end
    end   
    
endmodule