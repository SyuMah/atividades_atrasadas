class poly_sequence extends uvm_sequence #(memory_transaction);
  `uvm_object_utils(poly_sequence)
  function new(string name="poly_sequence");
    super.new(name);
  endfunction
  virtual task body();
    memory_transaction tr;
    write_transaction w;
    read_transaction r;
    repeat(6) begin
      if($urandom_range(0,1)) begin w=write_transaction::type_id::create("w"); tr=w; end
      else begin r=read_transaction::type_id::create("r"); tr=r; end
      if(!tr.randomize()) `uvm_fatal("SEQ","randomize falhou")
      `uvm_info("POLY",tr.convert2string(),UVM_LOW)
    end
  endtask
endclass
