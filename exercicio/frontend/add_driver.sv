
class add_driver extends uvm_driver #(add_item);
    `uvm_component_utils(add_driver)
    
    virtual soma_if vif;
    add_item req;
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction
    
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual soma_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal("NOVIF", "Virtual interface not set")
        end
    endfunction
    
    virtual task run_phase(uvm_phase phase);

   	// 2. Garante que o Driver começa a agir na PRÓXIMA borda de clock
        wait(vif.rst_n === 1);
	`uvm_info("DRV", "RESET", UVM_MEDIUM)

        forever begin
            @(vif.tb_cb);

            seq_item_port.get_next_item(req);
            //drive_transaction(req);

            vif.tb_cb.a <= req.a;
            vif.tb_cb.b <= req.b;

            `uvm_info("DRV", $sformatf("Driving: %s", req.convert2string()), UVM_LOW)
            seq_item_port.item_done();
        end
    endtask

   /* virtual task drive_transaction(add_item i_trans);
        @(vif.tb_cb);
        vif.tb_cb.a <= i_trans.a;
        vif.tb_cb.b <= i_trans.b;
        `uvm_info("DRV", $sformatf("Driving: %s", i_trans.convert2string()), UVM_LOW)
        
        // Aguarda um ciclo para o DUT processar ?
       // @(vif.tb_cb);
    endtask*/
    
endclass

