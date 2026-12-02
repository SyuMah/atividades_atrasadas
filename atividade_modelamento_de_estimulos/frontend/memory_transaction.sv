class memory_transaction extends uvm_sequence_item;
  `uvm_object_utils(memory_transaction)
  rand bit write;
  rand bit [5:0] address;
  rand bit [7:0] data;
  rand int delay;
  constraint c_delay {delay inside {[0:2]};}
  constraint c_data {write -> data != 0;}
  constraint c_write {write dist {1:=60,0:=40};}
  function new(string name="memory_transaction");
    super.new(name);
  endfunction
  virtual function string get_transaction_type();
    return "memory_transaction";
  endfunction
  virtual function string convert2string();
    if (write)
      return $sformatf("WRITE address=%0d data=%02h delay=%0d",address,data,delay);
    else
      return $sformatf("READ address=%0d delay=%0d",address,delay);
  endfunction
endclass
