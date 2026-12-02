`timescale 1ns/1ps
module divisor_fsm #(parameter N=8)(input logic clk,rst_n,start,input logic [N-1:0] a,b,output logic [N-1:0] q,r,output logic done,output logic erro);
typedef enum logic [1:0] {IDLE,STEP,FIM} st_t;
st_t st;
logic [N-1:0] A,Q,M;
logic [$clog2(N+1)-1:0] c;
wire [N:0] t={A,Q[N-1]};
wire ge=t>={1'b0,M};
assign q=Q;
assign r=A;
assign erro=(M==0);
always_ff @(posedge clk or negedge rst_n)
  if(!rst_n) begin st<=IDLE;done<=0;A<=0;Q<=0;M<=0;c<=0; end
  else case(st)
    IDLE: begin done<=0; if(start) begin Q<=a;M<=b;A<=0;c<=0;st<=(b==0)?FIM:STEP; end end
    STEP: begin A<=ge?t-M:t[N-1:0];Q<={Q[N-2:0],ge};c<=c+1;if(c==N-1) st<=FIM; end
    FIM: begin done<=1;st<=IDLE; end
    default: st<=IDLE;
  endcase
endmodule
