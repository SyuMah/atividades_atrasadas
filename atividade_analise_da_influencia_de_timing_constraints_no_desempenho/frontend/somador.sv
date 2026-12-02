module somador #(parameter N=16)(input logic clk,rst_n,input logic [N-1:0] a,b,output logic [N:0] s);
logic [N-1:0] ra,rb;
always_ff @(posedge clk or negedge rst_n)
  if(!rst_n) begin ra<=0;rb<=0;s<=0; end
  else begin ra<=a;rb<=b;s<=ra+rb; end
endmodule
