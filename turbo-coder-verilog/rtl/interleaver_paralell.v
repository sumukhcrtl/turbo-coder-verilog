`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    11:04:08 11/23/2022 
// Design Name: 
// Module Name:    interleaver_paralell 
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
module interleaver_paralell(in,out,clk);

input [7:0]in;
output reg out;
input clk;
reg [5:0] counter_p=5'd0;

always@(posedge clk) begin
if(counter_p<=5'd7) begin
counter_p<=counter_p+1;
end
else if(counter_p>5'd7 && counter_p<=5'd15) begin
out<=in[counter_p-8];
counter_p<=counter_p+1;
end
else if(counter_p>5'd15) begin
counter_p<=counter_p;
out<=out;
end
end

endmodule
