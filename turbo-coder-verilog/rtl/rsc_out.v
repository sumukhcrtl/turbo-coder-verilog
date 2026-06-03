`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    16:10:00 11/22/2022 
// Design Name: 
// Module Name:    rsc_out 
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
module rsc_out(clk,in,r_out,rst,parity_bits,rsc_out);

input clk,in,rst;
output reg [7:0] r_out;
output [7:0] parity_bits; 
output rsc_out;
integer i;
reg [4:0] counter=5'd0;
rsc r1(in,clk,rsc_out,rst,parity_bits);
always@(posedge clk) begin
if(counter<5'd2) begin
counter<=counter+1;
end
else if(counter>=5'd2 && counter<=5'd9) begin
r_out[counter-2]<=rsc_out;
counter<=counter+1;
end
else if(counter>5'd9) begin
r_out<=r_out;
end
end


endmodule
