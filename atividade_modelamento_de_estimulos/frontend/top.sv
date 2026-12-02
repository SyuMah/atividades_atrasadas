module top;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import memory_pkg::*;
  initial run_test("memory_test");
endmodule
