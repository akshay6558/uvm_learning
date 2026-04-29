// SystemVerilog Assertions Practice

module test_assertions (
  input logic clk,
  input logic req,
  input logic gnt
);

  // --- Immediate Assertions ---
  // TODO 1: Inside an always_comb block, write an immediate assertion
  // checking that 'req' and 'gnt' are never both high at the same time.
  // Use $error if it fails.


  // --- Concurrent Assertions ---
  // TODO 2: Write a concurrent property named 'req_gnt_prop' that checks:
  // If 'req' goes high, 'gnt' should go high 1 to 3 clock cycles later.


  // TODO 3: Assert the 'req_gnt_prop' property on posedge of clk.


endmodule
