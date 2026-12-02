class poly_sequence extends uvm_sequence #(memory_transaction);
  `uvm_object_utils(poly_sequence)
  function new(string name="poly_sequence");
    super.new(name);
  endfunction
  virtual task body();
    memory_transaction base_transaction;
    repeat (6) begin
      if ($urandom_range(0,1)==0) base_transaction=read_transaction::type_id::create("trans");
      else base_transaction=write_transaction::type_id::create("trans");
      if (!base_transaction.randomize()) `uvm_fatal("RAND","Falha ao randomizar a transacao")
      `uvm_info("POLY",$sformatf("tipo=%s | %s",base_transaction.get_transaction_type(),base_transaction.convert2string()),UVM_MEDIUM)
    end
  endtask
endclass
