// Practice: SystemVerilog Assertions and Coverage
// Goal: Write concurrent assertions and define a covergroup

module test_assertions_coverage(
  input clk,
  input valid,
  input ready,
  input [31:0] addr
);

  // --- 1. Assertions ---

  // TODO 1: Write a concurrent assertion checking that if 'valid' goes high,
  // 'ready' must go high within 1 to 5 clock cycles.
  // Your code here:


  // --- 2. Coverage ---

  // TODO 2: Create a covergroup named 'cg_axi_traffic' sampled at posedge clk.
  // It should contain:
  // - A coverpoint for 'addr' with bins for:
  //    - 'low' (0 to 1023)
  //    - 'high' (1024 to 2047)
  // Your code here:


  // Instantiate the covergroup
  // cg_axi_traffic cg_inst = new();

endmodule
