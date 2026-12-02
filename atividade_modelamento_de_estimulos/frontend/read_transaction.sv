class read_transaction extends memory_transaction;
  `uvm_object_utils(read_transaction)
  constraint c_only_read {write==0;}
  function new(string name="read_transaction");
    super.new(name);
  endfunction
  virtual function string convert2string();
    return {"[read_transaction]  ",super.convert2string()};
  endfunction
endclass
