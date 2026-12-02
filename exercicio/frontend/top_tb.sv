`include "uvm_macros.svh"
import uvm_pkg::*;
// xrun -64bit -sv -uvm soma_if.sv soma.sv top_tb.sv -f files.f -access +rwc -coverage all -covoverwrite -gui & 
// /tools/cadence/VMANAGER2409/tools.lnx86/bin/imc &

// após primeira criaçao da cobertura, sair do simvision
// 
module top_tb;

    logic clk;
    logic rst_n;

    soma_if s_if0(clk, rst_n);

    // DUT instance
    soma dut (
        s_if0.DUT
    );

    always #5 clk = ~clk;

    // Reset generation
    initial begin
        clk = 0;
	rst_n = 0;
        repeat(2) @s_if0.tb_cb;
        rst_n = 1;
    end

    // Reset generation
    initial begin
        // Set virtual interface
        uvm_config_db#(virtual soma_if)::set(null, "uvm_test_top.env.agent.*", "vif", s_if0);

        // Run test
        run_test("add_test");
    end
    // Stop simulation
    initial begin
        #1000;
        $display("=== SIMULATION FINISHED ===");
        $finish;
    end

endmodule

