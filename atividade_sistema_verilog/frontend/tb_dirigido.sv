`timescale 1ns/1ps
module tb_dirigido;
logic clk=0,rst_n=0,en=0;
logic [7:0] a=0,b=0;
logic [15:0] p;
logic [15:0] esp=0;
int ok=0,tot=0;
multiplicador dut(.*);
always #5 clk=~clk;
task aplica(input logic [7:0] x,y,input logic e);
  @(negedge clk); a=x;b=y;en=e;
  @(negedge clk);
  if(e) esp=x*y;
  tot++;
  if(p===esp) ok++;
  $display("%6t | a=%3d b=%3d en=%0b | p=%5d esperado=%5d | %s",$time,x,y,e,p,esp,(p===esp)?"PASS":"FAIL");
endtask
initial begin
  $shm_open("waves_dirigido.shm"); $shm_probe("AS");
  repeat(2) @(negedge clk); rst_n=1;
  aplica(3,4,1); aplica(255,255,1); aplica(0,200,1); aplica(100,100,0); aplica(15,15,1);
  aplica(1,1,1); aplica(128,2,1); aplica(77,0,0); aplica(200,3,1); aplica(255,1,1);
  aplica(16,16,1); aplica(99,99,0);
  $display("RESULTADO: %0d/%0d testes OK",ok,tot);
  $finish;
end
endmodule
