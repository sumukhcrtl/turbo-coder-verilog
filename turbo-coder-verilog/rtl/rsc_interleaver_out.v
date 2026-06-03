`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    11:49:15 11/23/2022 
// Design Name: 
// Module Name:    rsc_interleaver_out 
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
module rsc_interleaver_out(clk,inter_in,r_in_out,rst,parity_bits,rsc_interleaver_out);

input clk,inter_in,rst;

output reg [7:0] r_in_out;
output [7:0] parity_bits;
output rsc_interleaver_out;

reg [5:0] counter=6'd0;

wire  inter_out;
integer i;


interleaver_out i5(inter_in,inter_out,clk);
rsc r1(inter_out,clk,rsc_interleaver_out,rst,parity_bits);


always@(posedge clk) begin
if(counter<=6'd10) begin
counter<=counter+1;
end
else if(counter>6'd10 && counter<=5'd18) begin
r_in_out[counter-11]<=rsc_interleaver_out;
counter<=counter+1;
end
else if(counter>5'd18) begin
r_in_out<=r_in_out;
end
end
endmodule

