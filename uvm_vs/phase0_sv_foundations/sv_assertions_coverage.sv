// Practice File: SystemVerilog Assertions and Coverage

module test_assertions_coverage(input clk, input reset);

  bit req;
  bit ack;
  bit [1:0] state;

  // ==========================================
  // Assertions
  // ==========================================
  // TODO 1: Write a concurrent assertion named `assert_req_ack`.
  // - It should check that if `req` is high, `ack` must be high within 1 to 3 clock cycles.
  // - Use the implication operator `|->`.


  // ==========================================
  // Coverage
  // ==========================================
  // TODO 2: Define a covergroup named `cg_state_machine` triggered on posedge clk.
  // - Add a coverpoint for the `state` variable.
  // - Define specific bins for state 00, 01, and 10.
  // - Ignore state 11.


  // TODO 3: Instantiate the covergroup.


  initial begin
    $display("--- Testing Assertions and Coverage (Structural) ---");
    // Instantiate cg
  end

endmodule
