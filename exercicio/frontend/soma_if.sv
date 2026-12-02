
interface soma_if (input logic clk, input logic rst_n); // A interface é sincronizada por um clk

    // Sinais do módulo 'sum'
    //logic        rst_n;
    logic [7:0] a;
    logic [7:0] b;
    logic [7:0] result;
    logic        carry_o;

    // Clocking Block para o Testbench (TB)
    clocking tb_cb @(posedge clk);
        default input #5ns output #1ns; // Configuração de timing padrão
        
        // Sinais que o TB lê (saídas do DUT)
        input  result, carry_o;
        
        // Sinais que o TB escreve (entradas do DUT)
        output a, b;
    endclocking

    // Modport para o Testbench
    // O TB usará o clocking block para interagir
    modport TB (clocking tb_cb, input clk, input rst_n);

    // Modport para o DUT (Design Under Test)
    // Mapeia os sinais da interface para as portas do módulo 'sum'
    modport DUT (
        input  clk,
        input  rst_n,
        input  a,
        input  b,
        output result,
        output carry_o
    );

endinterface

