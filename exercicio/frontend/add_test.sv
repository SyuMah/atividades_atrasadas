`include "uvm_macros.svh"
import uvm_pkg::*;

class add_test extends uvm_test;
    `uvm_component_utils(add_test)
    
    add_env env;
    master_sequence seq;
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction
    
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = add_env::type_id::create("env", this);
        seq = master_sequence::type_id::create("seq");

        //seq.num_transactions = 3;
    endfunction
    
    virtual task run_phase(uvm_phase phase);
        phase.raise_objection(this);
        seq.start(env.agent.sequencer);
        #200; // Tempo extra para finalizar
        phase.drop_objection(this);
    endtask

endclass
