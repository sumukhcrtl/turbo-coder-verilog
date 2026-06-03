`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:11:09 11/22/2022 
// Design Name: 
// Module Name:    combiner 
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
module combiner(in,out,clk,rst);

input in;
output [23:0] out;
input rst,clk;
wire[7:0]in_out_out,r_in_out,r_out;

in_out m1(in,in_out_out,clk );
rsc_interleaver_out m2(clk,in,r_in_out,rst);
rsc_out m3(clk,in,r_out,rst);

assign out={r_in_out,r_out,in_out_out};
endmodule
