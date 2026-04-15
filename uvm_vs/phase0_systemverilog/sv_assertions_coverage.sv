// Practice File: SV Assertions and Coverage
// Objective: Write basic assertions and define a covergroup

module tb_assert_cover;
  logic clk = 0;
  logic req, ack;
  logic [1:0] mode;

  // Clock generation
  always #5 clk = ~clk;

  // ---------------------------------------------------------
  // TODO 1: Concurrent Assertion
  // - Write a property named 'p_handshake'
  // - It should check that if 'req' is high, 'ack' must go high on the next clock cycle (non-overlapping implication)
  // - Assert this property
  // ---------------------------------------------------------

  // ---------------------------------------------------------
  // TODO 2: Functional Coverage
  // - Define a covergroup named 'cg_fsm' triggered at the posedge of clk
  // - Add a coverpoint for 'mode'
  // - Define explicit bins for mode: 0 (IDLE), 1 (ACTIVE), 2 (WAIT)
  // ---------------------------------------------------------

  initial begin
    // Basic stimulus to test (no action required here)
    req = 0; ack = 0; mode = 0;
    #10 req = 1; mode = 1;
    #10 ack = 1; req = 0; mode = 2;
    #20 $finish;
  end

endmodule
