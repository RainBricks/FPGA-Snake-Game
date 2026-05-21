`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/20 12:50:43
// Design Name: 
// Module Name: video_timings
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


module video_timings#(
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
input wire iClk,iRst,
output wire [H_bits-1:0] oCountH,
output wire [V_bits-1:0] oCountV,
output wire oHs,oVs
);
    
    reg [H_bits-1:0] oCountH_current;
    reg [V_bits-1:0] oCountV_current;
    
    reg oHs_r,oVs_r;
    
    wire [H_bits-1:0] oCountH_next;
    wire [V_bits-1:0] oCountV_next;
    
    //reg enable;
    
    always@(posedge iClk)
    begin
        if(iRst)
        begin
            oCountH_current <= 0;
            oCountV_current <= 0;
        end
        else if(oCountH_current == H_TOT - 1)
        begin
            oCountH_current <= 0;
            if(oCountV == V_TOT - 1) oCountV_current <= 0;
            else oCountV_current <= oCountV_next;
        end
        else
        begin
            oCountH_current <= oCountH_next;
        end
    end
    
    assign oCountH = oCountH_current;
    
    assign oCountH_next = oCountH_current + 1;
    
    always@(*)
    begin
    if(iRst)
        oHs_r = 1;
    else
        if(oCountH_current >= WIDTH + H_FP && oCountH_current < WIDTH + H_FP + H_PW)
            oHs_r = 0;
         else
            oHs_r = 1;
    end
    
    assign oHs = oHs_r;
    
/*    always@(posedge iClk)
    begin
        if(iRst || (oCountV == V_TOT - 1 && enable))
            oCountV_current <= 0;
        else
            if(enable)
                oCountV_current <= oCountV_next;
            else
                oCountV_current <= oCountV_current;
    end*/
    
    assign oCountV = oCountV_current;
    
    assign oCountV_next = oCountV_current + 1;
    
    always@(*)
    begin
    if(iRst)
        oVs_r = 1;
    else
        if(oCountV_current >= HEIGHT + V_FP && oCountV_current <HEIGHT + V_FP + V_PW)
            oVs_r = 0;
         else
            oVs_r = 1;
    end
    
    assign oVs = oVs_r;
    
endmodule
