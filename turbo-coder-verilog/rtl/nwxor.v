`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:13:10 09/15/2022 
// Design Name: 
// Module Name:    nwxor 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module nwxor(in1,in2,out);
input in1, in2;
output reg out;

always@(in1 or in2)
begin
casex({in1,in2})
2'b00 : out =0;
2'b01 : out =1;
2'b10 : out =1;
2'b11 : out =0;
2'b1x : out =1;
2'b1z : out =1;
default :out=0;
endcase
end
endmodule

