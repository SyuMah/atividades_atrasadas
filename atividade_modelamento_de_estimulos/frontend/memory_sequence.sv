class memory_sequence extends uvm_sequence #(memory_transaction);
  rand int unsigned number_of_items;
  constraint c_number {number_of_items inside {[5:20]};}
  `uvm_object_utils(memory_sequence)
  function new(string name="memory_sequence");
    super.new(name);
  endfunction
  virtual task body();
    memory_transaction trans;
    repeat (number_of_items) begin
      trans=memory_transaction::type_id::create("trans");
      if (!trans.randomize()) `uvm_fatal("RAND","Falha ao randomizar a transacao")
      `uvm_info("MEM_SEQ",trans.convert2string(),UVM_MEDIUM)
    end
  endtask
endclass
