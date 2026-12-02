class write_transaction extends memory_transaction;
  `uvm_object_utils(write_transaction)
  constraint c_only_write {write==1;}
  function new(string name="write_transaction");
    super.new(name);
  endfunction
  virtual function string convert2string();
    return {"[write_transaction] ",super.convert2string()};
  endfunction
endclass
