`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    16:36:37 11/25/2022 
// Design Name: 
// Module Name:    deinterleaver 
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
module deinterleaver(in,out,clk
    );
input [7:0]in;
output reg [7:0] out;
input clk;

always@(posedge clk) begin
out[0]<=in[1];  
out[1]<=in[2];  
out[2]<=in[5];  
out[3]<=in[0];  
out[4]<=in[6];  
out[5]<=in[7];  
out[6]<=in[3];  
out[7]<=in[4];  

end

endmodule
