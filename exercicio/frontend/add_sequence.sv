
class add_sequence extends uvm_sequence #(add_item);
    `uvm_object_utils(add_sequence)

    rand int num_transactions = 100;

    function new(string name = "add_sequence");
        super.new(name);
    endfunction

    virtual task body();
        add_item trans_item;
        
        for (int i = 0; i < num_transactions; i++) begin
            trans_item = add_item::type_id::create($sformatf("add_item%0d", i));
            start_item(trans_item);
            if (!trans_item.randomize()) begin
                `uvm_error("SEQ", "Randomization failed")
            end

            finish_item(trans_item);
            `uvm_info("SEQ", $sformatf("Generated: %s", trans_item.convert2string()), UVM_LOW)

            trans_item.add_coverage.sample();
        end
    endtask

endclass

class constrained_sequence extends uvm_sequence #(add_item);
   `uvm_object_utils(constrained_sequence)
    
    function new(string name = "constrained_sequence");
        super.new(name);
    endfunction
    
    virtual task body();
        add_item item;
        item = add_item::type_id::create("add_item_constrained");

        repeat(50) begin
	    start_item(item);

	    if (!item.randomize() with {
                a % 2 == 0;
                b % 2 == 1;
                a inside {[2:126]}; 
                b inside {[1:127]}; 
            }) `uvm_error("SEQ", "Falha na randomizacao do item")

            finish_item(item);
	    `uvm_info("SEQ", $sformatf("Generated: %s", item.convert2string()), UVM_LOW)

            item.add_coverage.sample();
	end

    endtask
endclass

class master_sequence extends uvm_sequence #(add_item);
   `uvm_object_utils(master_sequence)
   `uvm_declare_p_sequencer(add_sequencer)

   // 1. Declare o handle para a sequência que você quer chamar
   constrained_sequence c_seq;
   add_sequence a_seq;

   function new(string name = "master_sequence");
       super.new(name);
   endfunction
    
   virtual task body();
        `uvm_info("MASTER", "Iniciando a execucao da sequence Pai...", UVM_LOW)
        c_seq = constrained_sequence::type_id::create("c_seq");
        a_seq = add_sequence::type_id::create("a_seq");

        `uvm_info("MASTER", "Chamando constrained_sequence (1 vez)", UVM_LOW)

        c_seq.start(m_sequencer);
      // `uvm_do(c_seq)

        `uvm_info("MASTER", "Chamando add_sequence (1 vez)", UVM_LOW)
      // `uvm_do_on(a_seq)
        a_seq.start(m_sequencer);
        `uvm_info("MASTER", "Execucao da sequence Pai finalizada.", UVM_LOW)
   endtask
endclass
