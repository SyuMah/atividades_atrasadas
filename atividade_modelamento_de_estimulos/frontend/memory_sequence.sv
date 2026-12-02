class memory_sequence extends uvm_sequence #(memory_transaction);
  `uvm_object_utils(memory_sequence)
  rand int number_of_items;
  constraint c_items {number_of_items inside {[5:20]};}
  function new(string name="memory_sequence");
    super.new(name);
  endfunction
  virtual task body();
    memory_transaction tr;
    `uvm_info("SEQ",$sformatf("gerando %0d transacoes",number_of_items),UVM_LOW)
    for(int i=0;i<number_of_items;i++) begin
      tr=memory_transaction::type_id::create("tr");
      if(!tr.randomize()) `uvm_fatal("SEQ","randomize falhou")
      `uvm_info("SEQ",$sformatf("[%0d] %s",i,tr.convert2string()),UVM_LOW)
    end
  endtask
endclass
