`timescale 1ns/1ps
module mdc_fsm #(parameter N=8)(input logic clk,rst_n,start,input logic [N-1:0] a,b,output logic [N-1:0] g,output logic done);
typedef enum logic [1:0] {IDLE,CALC,FIM} st_t;
st_t st;
logic [N-1:0] x,y;
assign g=x|y;
always_ff @(posedge clk or negedge rst_n)
  if(!rst_n) begin st<=IDLE;done<=0;x<=0;y<=0; end
  else case(st)
    IDLE: begin done<=0; if(start) begin x<=a;y<=b;st<=CALC; end end
    CALC: if(x==y||x==0||y==0) st<=FIM; else if(x>y) x<=x-y; else y<=y-x;
    FIM: begin done<=1;st<=IDLE; end
    default: st<=IDLE;
  endcase
endmodule
