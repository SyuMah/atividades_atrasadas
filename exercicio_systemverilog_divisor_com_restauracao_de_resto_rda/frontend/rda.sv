`timescale 1ns/1ps
module rda #(parameter N=8)(input logic clk,rst_n,start,input logic [N-1:0] a,b,output logic [N-1:0] q,r,output logic done,output logic erro);
typedef enum logic [2:0] {IDLE,SHIFT,SUB,REST,FIM} st_t;
st_t st;
logic [N:0] A;
logic [N-1:0] Q,M;
logic [$clog2(N+1)-1:0] c;
assign q=Q;
assign r=A[N-1:0];
assign erro=(M==0);
always_ff @(posedge clk or negedge rst_n)
  if(!rst_n) begin st<=IDLE;done<=0;A<=0;Q<=0;M<=0;c<=0; end
  else case(st)
    IDLE: begin done<=0; if(start) begin A<=0;Q<=a;M<=b;c<=0;st<=(b==0)?FIM:SHIFT; end end
    SHIFT: begin A<={A[N-1:0],Q[N-1]};Q<={Q[N-2:0],1'b0};st<=SUB; end
    SUB: begin A<=A-{1'b0,M};st<=REST; end
    REST: begin
      if(A[N]) begin A<=A+{1'b0,M};Q[0]<=1'b0; end else Q[0]<=1'b1;
      c<=c+1;
      st<=(c==N-1)?FIM:SHIFT;
    end
    FIM: begin done<=1;st<=IDLE; end
    default: st<=IDLE;
  endcase
endmodule
