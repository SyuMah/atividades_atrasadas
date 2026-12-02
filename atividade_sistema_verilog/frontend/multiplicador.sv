`timescale 1ns/1ps
module multiplicador(input logic clk,rst_n,en,input logic [7:0] a,b,output logic [15:0] p);
always_ff @(posedge clk or negedge rst_n)
  if(!rst_n) p<=0;
  else if(en) p<=a*b;
endmodule
