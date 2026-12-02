class add_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(add_scoreboard)
    localparam int BATCH_SIZE = 10;
    uvm_tlm_analysis_fifo #(add_item) item_fifo;
    uvm_analysis_export #(add_item) item_collected_export;
    int total_transactions = 0;
    int passed_transactions = 0;
    int failed_transactions = 0;
    int batches = 0;
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        item_fifo = new("item_fifo", this);
        item_collected_export = new("item_collected_export", this);
    endfunction
    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        item_collected_export.connect(item_fifo.analysis_export);
    endfunction
    function void verifica(add_item trans);
        logic [32:0] expected_result;
        logic [31:0] expected_sum;
        logic expected_carry;
        total_transactions++;
        expected_result = trans.a + trans.b;
        expected_sum = expected_result[31:0];
        expected_carry = expected_result[32];
        if ((trans.result === expected_sum) && (trans.carry_o === expected_carry)) begin
            passed_transactions++;
            `uvm_info("SCB", "Transaction PASSED", UVM_MEDIUM)
        end else begin
            failed_transactions++;
            `uvm_error("SCB", $sformatf("Transaction FAILED! Expected result=0x%8h, carry_o=%0d but got result=0x%8h, carry_o=%0d",
                                        expected_sum, expected_carry, trans.result, trans.carry_o))
        end
    endfunction
    virtual task run_phase(uvm_phase phase);
        add_item trans;
        forever begin
            wait (item_fifo.used() >= BATCH_SIZE);
            batches++;
            `uvm_info("SCB", $sformatf("Lote %0d: %0d dados na fifo, iniciando verificacao", batches, item_fifo.used()), UVM_LOW)
            repeat (BATCH_SIZE) begin
                item_fifo.get(trans);
                verifica(trans);
            end
        end
    endtask
    virtual function void report_phase(uvm_phase phase);
        `uvm_info("SCB", "=== SCOREBOARD FINAL RESULTS ===", UVM_LOW)
        `uvm_info("SCB", $sformatf("Lotes verificados: %0d (tamanho %0d)", batches, BATCH_SIZE), UVM_LOW)
        `uvm_info("SCB", $sformatf("Total Transactions: %0d", total_transactions), UVM_LOW)
        `uvm_info("SCB", $sformatf("Passed: %0d", passed_transactions), UVM_LOW)
        `uvm_info("SCB", $sformatf("Failed: %0d", failed_transactions), UVM_LOW)
        `uvm_info("SCB", $sformatf("Dados ainda na fifo, sem lote completo: %0d", item_fifo.used()), UVM_LOW)
        if (failed_transactions == 0) `uvm_info("SCB", "*** TEST PASSED ***", UVM_NONE)
        else `uvm_error("SCB", "*** TEST FAILED ***")
    endfunction
endclass
