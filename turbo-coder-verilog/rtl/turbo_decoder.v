`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:25:38 12/16/2022 
// Design Name: 
// Module Name:    turbo_decoder 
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
module turbo_decoder(in,rst,clk,siso_decoder_out_1,siso_decoder_out_2,siso_deinterleaver_out,siso_out,turbo_decoder_out);

input in;
input rst,clk;

wire [7:0] parity_bits_interleaver;
wire [7:0] parity_bits_rsc;
wire rsc_out,rsc_interleaver_out;
wire [23:0] out;

reg [4:0] counter=0;
reg [4:0] counter_1=0;
reg [4:0] counter_2=0;
reg [7:0] decoder_out_ram;
reg [7:0] siso_compared_out;

output  siso_decoder_out_1,siso_decoder_out_2;
output  [7:0] siso_deinterleaver_out;
output reg [7:0] siso_out;
output reg turbo_decoder_out;



turbo_encoder t1(in,out,clk,rst,parity_bits_interleaver,parity_bits_rsc,rsc_out,rsc_interleaver_out);
siso_decoder s1(parity_bits_interleaver,rsc_interleaver_out,siso_decoder_out_1,clk);
siso_decoder s2(parity_bits_rsc,rsc_out,siso_decoder_out_2,clk);
deinterleaver d1(decoder_out_ram,siso_deinterleaver_out,clk);



always@(posedge clk) begin

if(counter<12)
begin
counter<=counter+1;
end
else if(counter>=12 && counter<=18) begin
decoder_out_ram[0]<=1;
decoder_out_ram[counter-11]<=siso_decoder_out_1;
counter<=counter+1;
end 
else if(counter>18) begin
decoder_out_ram<=decoder_out_ram;
counter<=counter;
end

end




always@(posedge clk) begin

if(counter_1<3)
begin
counter_1<=counter_1+1;
end
else if(counter_1>=3 && counter_1<=9) begin
siso_out[0]<=1;
siso_out[counter_1-2]<=siso_decoder_out_2;
counter_1<=counter_1+1;
end 
else if(counter_1>9) begin
siso_out<=siso_out;
counter_1<=counter_1;
end

end




always@(posedge clk) begin

siso_compared_out[0]<=(siso_deinterleaver_out[0]==siso_out[0])?(siso_deinterleaver_out[0]&siso_out[0]):1'bx;
siso_compared_out[1]<=(siso_deinterleaver_out[1]==siso_out[1])?(siso_deinterleaver_out[1]&siso_out[1]):1'bx;
siso_compared_out[2]<=(siso_deinterleaver_out[2]==siso_out[2])?(siso_deinterleaver_out[2]&siso_out[2]):1'bx;
siso_compared_out[3]<=(siso_deinterleaver_out[3]==siso_out[3])?(siso_deinterleaver_out[3]&siso_out[3]):1'bx;
siso_compared_out[4]<=(siso_deinterleaver_out[4]==siso_out[4])?(siso_deinterleaver_out[4]&siso_out[4]):1'bx;
siso_compared_out[5]<=(siso_deinterleaver_out[5]==siso_out[5])?(siso_deinterleaver_out[5]&siso_out[5]):1'bx;
siso_compared_out[6]<=(siso_deinterleaver_out[6]==siso_out[6])?(siso_deinterleaver_out[6]&siso_out[6]):1'bx;
siso_compared_out[7]<=(siso_deinterleaver_out[7]==siso_out[7])?(siso_deinterleaver_out[7]&siso_out[7]):1'bx;

end

always@(posedge clk) begin

if(counter_2<20) begin
counter_2<=counter_2+1;
end
else if(counter_2>=20 && counter_2<=27) begin
turbo_decoder_out<=siso_compared_out[counter_2-20];
counter_2<=counter_2+1;
end
else if(counter_2>27) begin
turbo_decoder_out<=1'bx;
counter_2<=counter_2;
end

end


endmodule
