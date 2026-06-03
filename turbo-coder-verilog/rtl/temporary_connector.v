`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:23:04 12/15/2022 
// Design Name: 
// Module Name:    temporary_connector 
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
module temporary_connector(in,rst,clk,decoder_out,deinterleaver_out
    );
input in;
wire [23:0] out;
input rst,clk;

wire [7:0] parity_bits_interleaver;
wire [7:0] parity_bits_rsc;
wire rsc_out,rsc_interleaver_out;

reg [4:0] counter=0;

output  decoder_out;
reg [7:0] decoder_out_ram;
output  [7:0] deinterleaver_out;

turbo_encoder t1(in,out,clk,rst,parity_bits_interleaver,parity_bits_rsc,rsc_out,rsc_interleaver_out);
siso_decoder s1(parity_bits_interleaver,rsc_interleaver_out,decoder_out,clk);

always@(posedge clk) begin
if(counter<12)
begin
counter<=counter+1;
end
else if(counter>=12 && counter<=18) begin
decoder_out_ram[0]<=1;
decoder_out_ram[counter-11]<=decoder_out;
counter<=counter+1;
end 
else if(counter>18) begin
decoder_out_ram<=decoder_out_ram;
counter<=counter;
end
end
deinterleaver d1(decoder_out_ram,deinterleaver_out,clk);

endmodule
