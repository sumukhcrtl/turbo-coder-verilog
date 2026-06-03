`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    16:39:17 11/25/2022 
// Design Name: 
// Module Name:    divider 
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
module divider(in,out1,out2,out3,clk);

input [23:0] in;
output reg [7:0] out1,out2,out3;
input clk;

reg [5:0] counter=6'd0;

always@(posedge clk) begin
if(counter<=6'd7) begin
out1[counter]<=in[counter];
out2[counter]<=in[counter+6'd8];
out3[counter]<=in[counter+6'd16];
counter<=counter+1;
end 
else if(counter>6'd7) begin
out1<=out1;
out2<=out2;
out3<=out3;
counter<=6'd0;
end
end

endmodule
