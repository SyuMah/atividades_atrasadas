`timescale 1ns/1ps
module tb_constraints;
import pacote_transacao::*;
logic clk=0,rst_n=0,en=0;
logic [7:0] a=0,b=0;
logic [15:0] p;
logic [15:0] esp=0;
int ok=0,tot=0,n_en=0;
transacao t=new();
multiplicador dut(.*);
always #5 clk=~clk;
initial begin
  $shm_open("waves_constraints.shm"); $shm_probe("AS");
  repeat(2) @(negedge clk); rst_n=1;
  repeat(40) begin
    if(!t.randomize()) $fatal(1,"randomize falhou");
    @(negedge clk); a=t.a;b=t.b;en=t.en;
    @(negedge clk);
    if(t.en) begin esp=t.a*t.b; n_en++; end
    tot++;
    if(p===esp) ok++;
    $display("%6t | %s | p=%5d esperado=%5d | %s",$time,t.convert2string(),p,esp,(p===esp)?"PASS":"FAIL");
  end
  $display("RESULTADO: %0d/%0d testes OK, %0d com enable=1",ok,tot,n_en);
  $finish;
end
endmodule
