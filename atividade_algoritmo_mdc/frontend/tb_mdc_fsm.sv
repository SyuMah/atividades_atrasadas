`timescale 1ns/1ps
module tb_mdc_fsm;
localparam N=8;
logic clk=0,rst_n=0,start=0;
logic [N-1:0] a,b,g;
logic done;
int ok=0,tot=0;
mdc_fsm #(N) dut(.clk,.rst_n,.start,.a,.b,.g,.done);
always #5 clk=~clk;
function automatic int ref_mdc(int x,int y);
  while(y!=0) begin int t=y; y=x%y; x=t; end
  return x;
endfunction
task teste(input logic [N-1:0] x,y);
  @(negedge clk); a=x;b=y;start=1;
  @(negedge clk); start=0;
  @(posedge done); @(negedge clk);
  tot++;
  if(g==ref_mdc(x,y)) ok++;
  $display("%6t | mdc(%3d,%3d) = %3d (esperado %3d) | %s",$time,x,y,g,ref_mdc(x,y),(g==ref_mdc(x,y))?"PASS":"FAIL");
endtask
initial begin
  $shm_open("waves.shm"); $shm_probe("AS");
  repeat(3) @(negedge clk); rst_n=1;
  teste(48,18); teste(100,75); teste(17,13); teste(255,85); teste(36,60); teste(7,7);
  teste(0,5); teste(9,0); teste(128,96); teste(250,100); teste(221,34); teste(144,89);
  $display("RESULTADO: %0d/%0d testes OK",ok,tot);
  $finish;
end
endmodule
