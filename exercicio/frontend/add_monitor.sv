
class add_monitor extends uvm_monitor;
    `uvm_component_utils(add_monitor)
    
    virtual soma_if vif;
    uvm_analysis_port #(add_item) item_collected_port;
    
    add_item trans_collected;
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
        item_collected_port = new("item_collected_port", this);
    endfunction
    
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual soma_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal("NOVIF", "Virtual interface not set")
        end

    endfunction
    
    virtual task run_phase(uvm_phase phase);
        forever begin
            @(vif.tb_cb);
            if (!vif.rst_n) begin
                `uvm_info("MON", "RESET", UVM_MEDIUM)
            end else begin
                trans_collected = add_item::type_id::create("trans_collected");
                // Capture transaction data
                trans_collected.a = vif.a;
                trans_collected.b = vif.b;

                @(vif.tb_cb);
                trans_collected.result = vif.tb_cb.result;
                trans_collected.carry_o = vif.tb_cb.carry_o;
                
                // Send transaction to scoreboard
                item_collected_port.write(trans_collected);
                
                `uvm_info("MON", $sformatf("Monitored: %s", trans_collected.convert2string()), UVM_MEDIUM)
            end
        end
    endtask
    
endclass
