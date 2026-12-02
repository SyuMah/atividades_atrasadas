`timescale 1ns/1ps
module tb_divisor_fsm;
localparam N=8;
logic clk=0,rst_n=0,start=0;
logic [N-1:0] a,b,q,r;
logic done,erro;
int ok=0,tot=0;
divisor_fsm #(N) dut(.clk,.rst_n,.start,.a,.b,.q,.r,.done,.erro);
always #5 clk=~clk;
task teste(input logic [N-1:0] x,y);
  @(negedge clk); a=x;b=y;start=1;
  @(negedge clk); start=0;
  @(posedge done); @(negedge clk);
  tot++;
  if(y==0) begin
    if(erro) ok++;
    $display("%6t | %3d / %3d | divisao por zero, erro=%b | %s",$time,x,y,erro,erro?"PASS":"FAIL");
  end else begin
    if(q==x/y && r==x%y) ok++;
    $display("%6t | %3d / %3d | q=%3d r=%3d (esperado q=%3d r=%3d) | %s",$time,x,y,q,r,x/y,x%y,(q==x/y&&r==x%y)?"PASS":"FAIL");
  end
endtask
initial begin
  $shm_open("waves.shm"); $shm_probe("AS");
  repeat(3) @(negedge clk); rst_n=1;
  teste(100,7); teste(255,5); teste(1,1); teste(0,9); teste(9,9); teste(7,10);
  teste(200,13); teste(128,2); teste(255,255); teste(81,9); teste(250,16); teste(37,0);
  $display("RESULTADO: %0d/%0d testes OK",ok,tot);
  $finish;
end
endmodule
