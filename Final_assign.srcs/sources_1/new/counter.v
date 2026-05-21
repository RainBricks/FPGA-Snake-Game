`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/06 15:01:12
// Design Name: 
// Module Name: counter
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


module counter#(
    parameter LIM = 150,
    parameter N = $clog2(LIM)
)
(
    input wire iRst,
    input wire iClk,
    input wire w_Rst,
    output wire[N-1:0] oQ
);


    reg[N-1:0] r_currentNum;
    wire[N-1:0] w_nextNum;
    
    always@(posedge iClk)
    begin
        if(iRst == 1||w_Rst == 1)
            r_currentNum <= 0;   
        else
            if(r_currentNum == LIM - 1)
                r_currentNum <= 0;
            else
                r_currentNum <= w_nextNum;
    end
    
    assign w_nextNum = r_currentNum + 1;
    assign oQ = r_currentNum;
    
endmodule
