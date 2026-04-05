// Practice: SystemVerilog Assertions and Coverage - SOLUTIONS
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
  // Solution:
  property valid_ready_handshake;
    @(posedge clk) valid |-> ##[1:5] ready;
  endproperty

  assert property(valid_ready_handshake)
    else $error("Protocol Violation: valid asserted but ready did not follow within 1-5 cycles.");

  // --- 2. Coverage ---

  // TODO 2: Create a covergroup named 'cg_axi_traffic' sampled at posedge clk.
  // It should contain:
  // - A coverpoint for 'addr' with bins for:
  //    - 'low' (0 to 1023)
  //    - 'high' (1024 to 2047)
  // Solution:
  covergroup cg_axi_traffic @(posedge clk);
    cp_addr: coverpoint addr {
      bins low = {[0:1023]};
      bins high = {[1024:2047]};
    }
  endgroup

  // Instantiate the covergroup
  cg_axi_traffic cg_inst = new();

endmodule
