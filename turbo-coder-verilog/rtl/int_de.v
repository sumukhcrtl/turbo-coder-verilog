`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:22:03 12/12/2022 
// Design Name: 
// Module Name:    int_de 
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
module int_de(in,out,clk
    );
input in,clk;
output  [7:0] out;
wire [7:0] temp_out;

interleaver i1(in,temp_out,clk);
deinterleaver d1(temp_out,out);
endmodule
