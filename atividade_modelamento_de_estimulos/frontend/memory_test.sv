class memory_test extends uvm_test;
  `uvm_component_utils(memory_test)
  function new(string name,uvm_component parent);
    super.new(name,parent);
  endfunction
  virtual task run_phase(uvm_phase phase);
    memory_sequence seq;
    poly_sequence pseq;
    phase.raise_objection(this);
    seq=memory_sequence::type_id::create("seq");
    if (!seq.randomize() with {number_of_items==10;}) `uvm_fatal("RAND","Falha ao randomizar a sequencia")
    seq.start(null);
    `uvm_info("TEST",$sformatf("sequencia gerou %0d transacoes",seq.number_of_items),UVM_LOW)
    pseq=poly_sequence::type_id::create("pseq");
    pseq.start(null);
    phase.drop_objection(this);
  endtask
endclass
