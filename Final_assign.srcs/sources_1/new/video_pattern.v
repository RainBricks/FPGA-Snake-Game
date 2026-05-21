`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/20 14:51:57
// Design Name: 
// Module Name: video_pattern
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


module video_pattern#(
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
parameter V_bits = $clog2(V_TOT),

parameter SCREENSIZE = WIDTH * HEIGHT,

parameter X_INIT = 320,
parameter Y_INIT = 240,
parameter SIZE1 = 40,

parameter QUEUE_LENGTH = WIDTH * HEIGHT / SIZE1 / SIZE1,
parameter Q_bits = $clog2(QUEUE_LENGTH) + 1
)
(
input wire iClk,iRst,
input wire [H_bits-1:0] CountH,
input wire [V_bits-1:0] CountV,
input wire [9:0] oShapeX,oShapeY,
//input wire [5:0] oShapeSize,
input wire [3:0] FSM_current,
input wire [3:0] FSM_last,
output wire [7:0] oGreen,oBlue,oRed,
output wire oActive,
output wire o_Rst
);
    integer i,j;
    integer start;
    integer idx;
    
    localparam TOTAL_CELLS = (WIDTH / SIZE1) * (HEIGHT / SIZE1);
    
    localparam idle = 5;
    localparam right = 0;//right
    localparam left = 1;//left
    localparam down = 2;//down
    localparam up = 3;//up
    
    localparam hori = 0;//snake's body is horizontal
    localparam vert = 1;//vertical
    localparam d_l = 2;//down-to-left
    localparam u_l = 3;//up-to-left
    localparam d_r = 4;//down-to-right
    localparam u_r = 5;//up-to-right
    localparam head_h = 6;//snake head horizontal
    localparam head_v = 7;//snake head vertical


    
    reg r_rst;
    
    reg [7:0] oGreen_r,oBlue_r,oRed_r;
    reg oActive_r;
    //give each 'logic pixel' of screen a place to store data
    reg rRAM [0:SCREENSIZE / SIZE1 / SIZE1 - 1];//red
    reg bRAM [0:SCREENSIZE / SIZE1 / SIZE1 - 1];//blue
    reg gRAM [0:SCREENSIZE / SIZE1 / SIZE1 - 1];//green
    reg [2:0] dRAM [0:SCREENSIZE / SIZE1 / SIZE1 - 1];//data
    
    reg [9:0] snakeX[0:QUEUE_LENGTH - 1];
    reg [9:0] snakeY[0:QUEUE_LENGTH - 1];
    reg [Q_bits - 1:0] last;
    reg [Q_bits - 1:0] first;
    
    
    reg found;
    reg [Q_bits-1:0] found_index;
    
    reg [Q_bits-1:0] rand_index; 
    
    assign o_Rst = r_rst;
    

    always @(posedge iClk) 
    begin
        if (iRst) 
        begin
            rand_index <= {Q_bits{1'b1}};   // choose whatever seed(not 0)
        end 
        else 
        begin
            rand_index <= {rand_index[Q_bits-2:0],
                           rand_index[Q_bits-1] ^ rand_index[Q_bits-2]};
        end
    end
    
    
    // use rand_index as the start of rand, find an empty
// empty：rRAM == 0 && bRAM == 0 && gRAM == 0（not on snake body）
    always @(*) 
    begin
        found       = 1'b0;
        found_index = {Q_bits{1'b0}};
    
        for (j = 0; j < TOTAL_CELLS; j = j + 1) 
        begin
            idx = (rand_index + j) % TOTAL_CELLS;
            if (!found &&
                rRAM[idx] == 1'b0 &&
                bRAM[idx] == 1'b0 &&
                gRAM[idx] == 1'b0)
            begin
                found       = 1'b1;
                found_index = idx[Q_bits-1:0];
            end
        end
    end





    //always@(*) begin//find a empty place to place green block(or food)
    //    found = 0;
    //    found_index = 0;
    //    if(rRAM[0] != 0 || bRAM[0] != 0 || gRAM[0] != 0)//if position zero is not empty
    //    begin
    //        for (j = 0; j < (WIDTH / SIZE1) * (HEIGHT / SIZE1); j = j + 1)//we go find an available place
    //        begin
    //            if (!found && rRAM[j] == 0 && bRAM[j] == 0 && gRAM[j] == 0)
    //            begin
    //                found = 1;
    //                found_index = j;
    //            end
    //        end
    //    end
    //    else
    //    begin
    //        found = 1;//else we just use position zero
    //    end
    //end

    always@(posedge iClk)//update every pixel
    begin
        if(iRst)
        begin
            oRed_r <= 0;
            oBlue_r <= 0;
            oGreen_r <= 0;
            oActive_r <= 0;
        end
       
        else if(CountH >= 0 && CountH < WIDTH && CountV >= 0 && CountV < HEIGHT)//read the value inside the ram
        begin
            if(r_rst)//if internal reset is high then screen is yellow
            begin
                oRed_r <= 255;
                oBlue_r <= 0;
                oGreen_r <= 255;
                oActive_r <= 255;
            end
            else
            begin
                if(rRAM[((CountV / SIZE1) * (WIDTH / SIZE1) + CountH / SIZE1)] && bRAM[((CountV / SIZE1) * (WIDTH / SIZE1) + CountH / SIZE1)] && gRAM[((CountV / SIZE1) * (WIDTH / SIZE1) + CountH / SIZE1)])//if it's white
                begin
                    case(dRAM[((CountV / SIZE1) * (WIDTH / SIZE1) + CountH / SIZE1)])
                        hori:
                        begin
                            if(CountV < (CountV / SIZE1 * SIZE1) + SIZE1 / 8 || CountV > ((CountV / SIZE1 + 1) * SIZE1) - SIZE1 / 8)//outsize the body
                            begin
                                oRed_r <= 0;
                                oBlue_r <= 0;
                                oGreen_r <= 0;//set to black
                            end
                            else
                            begin
                                oRed_r <= 255;
                                oBlue_r <= 255;
                                oGreen_r <= 255;//set to white
                            end
                        end
                        vert:
                        begin
                            if(CountH < (CountH / SIZE1 * SIZE1) + SIZE1 / 8 || CountH > ((CountH / SIZE1 + 1) * SIZE1) - SIZE1 / 8)//outside the body
                            begin
                                oRed_r <= 0;
                                oBlue_r <= 0;
                                oGreen_r <= 0;//set to black
                            end
                            else
                            begin
                                oRed_r <= 255;
                                oBlue_r <= 255;
                                oGreen_r <= 255;//set to white
                            end
                        end
                        d_l://down-to-left
                        begin
                            if(CountV < (CountV / SIZE1 * SIZE1) + SIZE1 / 8 || //upper bound
                            CountH > ((CountH / SIZE1 + 1) * SIZE1) - SIZE1 / 8 || //right bound
                            ((CountH - CountH / SIZE1 * SIZE1 < CountV - CountV / SIZE1 * SIZE1 ) && (CountV - CountV / SIZE1 * SIZE1 - (CountH - CountH / SIZE1 * SIZE1) >= SIZE1 - SIZE1 / 8)) ||//left down corner, y>x and y-x >= 35
                            ((CountH - CountH / SIZE1 * SIZE1 > CountV - CountV / SIZE1 * SIZE1 ) && (CountH - CountH / SIZE1 * SIZE1 - (CountV - CountV / SIZE1 * SIZE1) >= SIZE1 / 2))//right up corner, y<x and x-y >= 20
                             )
                            begin
                                oRed_r <= 0;
                                oBlue_r <= 0;
                                oGreen_r <= 0;//set to black
                            end
                            else
                            begin
                                oRed_r <= 255;
                                oBlue_r <= 255;
                                oGreen_r <= 255;//set to white
                            end
                        end
                        u_l://up-to-left
                        begin
                            if(CountV > ((CountV / SIZE1 + 1) * SIZE1) - SIZE1 / 8 || //lower bound
                            CountH > ((CountH / SIZE1 + 1) * SIZE1) - SIZE1 / 8 || //right bound
                            CountV - CountV / SIZE1 * SIZE1 + (CountH - CountH / SIZE1 * SIZE1) <= SIZE1 / 8 ||//left up corner, y+x <= 5
                            CountH - CountH / SIZE1 * SIZE1 + (CountV - CountV / SIZE1 * SIZE1) >= SIZE1 + SIZE1 / 2//right down corner, y+x >= 60
                             )
                            begin
                                oRed_r <= 0;
                                oBlue_r <= 0;
                                oGreen_r <= 0;//set to black
                            end
                            else
                            begin
                                oRed_r <= 255;
                                oBlue_r <= 255;
                                oGreen_r <= 255;//set to white
                            end
                        end
                        d_r://down-to-right
                        begin
                            if(CountV < (CountV / SIZE1 * SIZE1) + SIZE1 / 8 || //upper bound
                           CountH < (CountH / SIZE1 * SIZE1) + SIZE1 / 8 || //left bound
                            CountV - CountV / SIZE1 * SIZE1 + (CountH - CountH / SIZE1 * SIZE1) <= SIZE1 / 2 ||//left up corner, y+x <= 20
                            CountH - CountH / SIZE1 * SIZE1 + (CountV - CountV / SIZE1 * SIZE1) >= SIZE1 * 2 - SIZE1 / 8//right down corner, y+x >= 75
                             )
                            begin
                                oRed_r <= 0;
                                oBlue_r <= 0;
                                oGreen_r <= 0;//set to black
                            end
                            else
                            begin
                                oRed_r <= 255;
                                oBlue_r <= 255;
                                oGreen_r <= 255;//set to white
                            end
                        end
                        u_r://up-to-right
                        begin
                            if(CountV > ((CountV / SIZE1 + 1) * SIZE1) - SIZE1 / 8 || //lower bound
                            CountH < (CountH / SIZE1 * SIZE1) + SIZE1 / 8 || //left bound
                            ((CountH - CountH / SIZE1 * SIZE1 < CountV - CountV / SIZE1 * SIZE1 ) && (CountV - CountV / SIZE1 * SIZE1 - (CountH - CountH / SIZE1 * SIZE1) >= SIZE1 / 2)) ||//left down corner, y>x and y-x >= 20
                            ((CountH - CountH / SIZE1 * SIZE1 > CountV - CountV / SIZE1 * SIZE1 ) && (CountH - CountH / SIZE1 * SIZE1 - (CountV - CountV / SIZE1 * SIZE1) >= SIZE1 - SIZE1 / 8))//right up corner, y<x and x-y >= 35
                             )
                            begin
                                oRed_r <= 0;
                                oBlue_r <= 0;
                                oGreen_r <= 0;//set to black
                            end
                            else
                            begin
                                oRed_r <= 255;
                                oBlue_r <= 255;
                                oGreen_r <= 255;//set to white
                            end
                        end
                        head_h://snake head horizontal
                        begin
                            if(
                             
                             (
                            ((CountH - CountH / SIZE1 * SIZE1 >= SIZE1 / 2 - 2) && (CountH - CountH / SIZE1 * SIZE1 <= SIZE1 / 2 + 2)) &&
                            
                            ( 
                            ((CountV - CountV / SIZE1 * SIZE1 >= SIZE1 / 4 - 2) && (CountV - CountV / SIZE1 * SIZE1 <= SIZE1 / 4 + 2)) || 
                            ((CountV - CountV / SIZE1 * SIZE1 >= SIZE1 / 4 * 3 - 2) && (CountV - CountV / SIZE1 * SIZE1 <= SIZE1 / 4 * 3 + 2)) //two eyes of the snake
                            )
                            
                            )||
                            
                            (CountV < (CountV / SIZE1 * SIZE1) + SIZE1 / 8 || CountV > ((CountV / SIZE1 + 1) * SIZE1) - SIZE1 / 8)//up and down bound of the snake
                            ||
                            (CountH < (CountH / SIZE1 * SIZE1) + SIZE1 / 8 || CountH > ((CountH / SIZE1 + 1) * SIZE1) - SIZE1 / 8)//left and right bound of the snake
                            )
                            begin
                                oRed_r <= 0;
                                oBlue_r <= 0;
                                oGreen_r <= 0;//set to black
                            end
                            else
                            begin
                                oRed_r <= 255;
                                oBlue_r <= 255;
                                oGreen_r <= 255;//set to white
                            end
                        end
                        head_v://snake head vertical
                        begin
                            if(
                             
                             (
                            ((CountV - CountV / SIZE1 * SIZE1 >= SIZE1 / 2 - 2) && (CountV - CountV / SIZE1 * SIZE1 <= SIZE1 / 2 + 2)) &&
                            
                            ( 
                            ((CountH - CountH / SIZE1 * SIZE1 >= SIZE1 / 4 - 2) && (CountH - CountH / SIZE1 * SIZE1 <= SIZE1 / 4 + 2)) || 
                            ((CountH - CountH / SIZE1 * SIZE1 >= SIZE1 / 4 * 3 - 2) && (CountH - CountH / SIZE1 * SIZE1 <= SIZE1 / 4 * 3 + 2)) //two eyes of the snake
                            )
                            
                            )||
                            
                            (CountH < (CountH / SIZE1 * SIZE1) + SIZE1 / 8 || CountH > ((CountH / SIZE1 + 1) * SIZE1) - SIZE1 / 8)//left and right bound of the snake
                            ||
                            (CountV < (CountV / SIZE1 * SIZE1) + SIZE1 / 8 || CountV > ((CountV / SIZE1 + 1) * SIZE1) - SIZE1 / 8)//up and down bound of the snake
                            
                            )
                            begin
                                oRed_r <= 0;
                                oBlue_r <= 0;
                                oGreen_r <= 0;//set to black
                            end
                            else
                            begin
                                oRed_r <= 255;
                                oBlue_r <= 255;
                                oGreen_r <= 255;//set to white
                            end
                        end
                        default:
                        begin
                            oRed_r <= 255;
                            oBlue_r <= 255;
                            oGreen_r <= 255;//set to white
                        end
                    endcase
                end
                
                else
                begin
                    oRed_r <= (rRAM[((CountV / SIZE1) * (WIDTH / SIZE1) + CountH / SIZE1)]?255:0);//countv*width+counth is current pixel, and we divided it by the size of a logic pixel, we get the position of current logic pixel
                    oBlue_r <= (bRAM[((CountV / SIZE1) * (WIDTH / SIZE1) + CountH / SIZE1)]?255:0);
                    oGreen_r <= (gRAM[((CountV / SIZE1) * (WIDTH / SIZE1) + CountH / SIZE1)]?255:0);
                end
                oActive_r <= 1;
            end
        end
        
        else //at undefined place the pixel is nothing
        begin
            oRed_r <= 0;
            oBlue_r <= 0;
            oGreen_r <= 0;
            oActive_r <= 0;    
        end
    end

    assign oRed = oRed_r;
    assign oBlue = oBlue_r;
    assign oGreen = oGreen_r;
    assign oActive = oActive_r;
    

    always@(posedge iClk)
    begin
        if(iRst)
        begin
            r_rst <= 0;
            last <= 1;//if reset, clear the queue
            first <= 0;
            snakeX[0] <= X_INIT;
            snakeY[0] <= Y_INIT;//because this is sequential sync, at this moment oShapeX and oShapeY won't be updated, so do it manually
            for (i = 0;i < WIDTH / SIZE1 * HEIGHT / SIZE1;i = i + 1)
            begin
                if(i == 0)
                begin
                    rRAM [i] <= 0;
                    bRAM [i] <= 0;
                    gRAM [i] <= 1;//set to green
                end
                else if(i == X_INIT / SIZE1 + Y_INIT / SIZE1 * WIDTH / SIZE1)//at the initial snake head
                begin
                    rRAM [i] <= 1;
                    bRAM [i] <= 1;
                    gRAM [i] <= 1;//set to white
                    dRAM [i] <= head_v;
                end
                else
                begin
                    rRAM [i] <= 0;
                    bRAM [i] <= 0;
                    gRAM [i] <= 0;//clear the RAM
                end
            end
        end
        
        else if(r_rst)
        begin
        //do nothing
        end
        
        else
        begin
            if(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)] == oShapeX && snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)] == oShapeY)//if we didn't move
            begin//we set the current logic pixel block to white and data to head_v
                rRAM [(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] <= 1;
                bRAM [(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] <= 1;
                gRAM [(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] <= 1;
                if(FSM_current == idle)dRAM [(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] <= head_v;
                else //do nothing
                begin
                end
                if(found && (first + 1 == last || first + 1 - 192 == last))//if length of the snake is 1
                    gRAM[0] <= 1;//we rerender the food
                else //do nothing
                begin
                end
            end
            /*if(FSM_current == idle)//if we are at idle state didn't move
            begin//we set the current logic pixel block to white and data to head_v
                rRAM [X_INIT / SIZE1 + Y_INIT / SIZE1 * WIDTH / SIZE1] <= 1;
                bRAM [X_INIT / SIZE1 + Y_INIT / SIZE1 * WIDTH / SIZE1] <= 1;
                gRAM [X_INIT / SIZE1 + Y_INIT / SIZE1 * WIDTH / SIZE1] <= 1;
                dRAM [X_INIT / SIZE1 + Y_INIT / SIZE1 * WIDTH / SIZE1] <= head_v;
                gRAM [0] <= 1;//rerender the food
            end*/
            
            else//if snake moved or state is unknow
            begin
                if(rRAM[(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] == 0 && 
                bRAM[(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] == 0 && 
                gRAM[(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] == 0)//if the current position of snake's head is empty
                begin
                    snakeX[last] <= oShapeX;
                    snakeY[last] <= oShapeY;//put this position into the snake queue
    
                    rRAM [(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] <= 1;
                    bRAM [(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] <= 1;
                    gRAM [(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] <= 1;//set this logic block to white
                    dRAM [(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] <= (FSM_current == left||FSM_current == right)?head_h:head_v;//if left or right, data is head_h,else is head_v
                    
                    case(FSM_current)//update data of last position
                        up:
                        begin
                            case(FSM_last)
                                up:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= vert;
                                left:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= u_r;//cause we are "entering from right"(moving towards left) and destination is up, so is up-right corner
                                right:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= u_l;//the same, entering from down
                                default:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= vert;
                            endcase
                        end
                        
                        down:
                        begin
                            case(FSM_last)
                                down:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= vert;
                                left:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= d_r;
                                right:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= d_l;
                                default:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= vert;
                            endcase
                        end
                        
                        left:
                        begin
                            case(FSM_last)
                                up:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= d_l;
                                down:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= u_l;
                                left:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= hori;
                                default:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= hori;
                            endcase
                        end
                        
                        right:
                        begin
                            case(FSM_last)
                                up:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= d_r;
                                down:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= u_r;
                                right:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= hori;
                                default:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= hori;
                            endcase
                        end
                        
                        default:
                        begin
                            //do nothing
                        end
                    endcase
    
                    rRAM [(snakeX[first]) / SIZE1 + (snakeY[first]) / SIZE1 * WIDTH / SIZE1] <= 0;
                    bRAM [(snakeX[first]) / SIZE1 + (snakeY[first]) / SIZE1 * WIDTH / SIZE1] <= 0;
                    gRAM [(snakeX[first]) / SIZE1 + (snakeY[first]) / SIZE1 * WIDTH / SIZE1] <= 0;//clear the snake tail
                    if(first < QUEUE_LENGTH - 1)first <= first + 1;
                    else first <= 0;
                    if(last < QUEUE_LENGTH - 1)last <= last + 1;
                    else last <= 0;
                end
                
                else if(rRAM[(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] == 1 &&                                      
                bRAM[(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] == 1 &&                                              
                gRAM[(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] == 1)//if the current position is white, you crashed into yourself, you died!
                begin
                    r_rst <= 1;//internal reset
                end
                
                else if(rRAM[(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] == 0 && 
                bRAM[(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] == 0 && 
                gRAM[(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] == 1)//if the current position is green, you gain length
                begin
                    snakeX[last] <= oShapeX;
                    snakeY[last] <= oShapeY;//put this position into the snake queue
                    if(last <QUEUE_LENGTH - 1)last <= last + 1;
                    else last <= 0;
                    rRAM [(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] <= 1;
                    bRAM [(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] <= 1;
                    gRAM [(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] <= 1;//set this logic block to white and don't clean the tail
                    dRAM [(oShapeX) / SIZE1 + (oShapeY) / SIZE1 * WIDTH / SIZE1] <= (FSM_current == left||FSM_current == right)?head_h:head_v;//if left or right, data is head_h,else is head_v
                    
                    case(FSM_current)//update data of last position
                        up:
                        begin
                            case(FSM_last)
                                up:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= vert;
                                left:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= u_r;//cause we are "entering from right"(moving towards left) and destination is up, so is up-right corner
                                right:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= u_l;//the same, entering from down
                                default:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= vert;
                            endcase
                        end
                        
                        down:
                        begin
                            case(FSM_last)
                                down:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= vert;
                                left:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= d_r;
                                right:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= d_l;
                                default:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= vert;
                            endcase
                        end
                        
                        left:
                        begin
                            case(FSM_last)
                                up:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= d_l;
                                down:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= u_l;
                                left:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= hori;
                                default:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= hori;
                            endcase
                        end
                        
                        right:
                        begin
                            case(FSM_last)
                                up:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= d_r;
                                down:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= u_r;
                                right:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= hori;
                                default:dRAM [(snakeX[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 + (snakeY[(last == 0)?QUEUE_LENGTH - 1:(last - 1)]) / SIZE1 * WIDTH / SIZE1] <= hori;
                            endcase
                        end
                        
                        default:
                        begin
                            //do nothing
                        end
                    endcase
                    
                    if (found) 
                    begin
                        //used <= 1;//we'll use the current place
                        gRAM[found_index] <= 1;
                    end
                    else r_rst <= 1;//if didn't found, we reach the end of the game
                end
                
                else//if current position is at an unknown state
                begin
                    r_rst <= 1;//error occurs, we reset
                end
            end
        end
    end
   
endmodule
