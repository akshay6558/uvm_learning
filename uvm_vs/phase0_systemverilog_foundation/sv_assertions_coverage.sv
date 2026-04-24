`timescale 1ns/1ps

module sv_assertions_coverage(input clk, input reset);

  // =========================================================================
  // TOPIC 1: Assertions
  // =========================================================================

  bit req, grant;

  // TODO 1: Write a concurrent assertion `assert_grant` that checks:
  // If `req` is high, `grant` must be high within 1 to 3 clock cycles.
  // Use property and sequence.



  // =========================================================================
  // TOPIC 2: Functional Coverage
  // =========================================================================

  bit [2:0] state;
  bit [1:0] cmd; // 00: Read, 01: Write, 10: Idle, 11: Reset

  // TODO 2: Create a covergroup `cg_axi` triggered on posedge clk.
  // Add a coverpoint for `state` with bins for:
  // - IDLE: 0
  // - ACTIVE: 1 to 5
  // - ERROR: 6, 7
  // Add a coverpoint for `cmd`.
  // Add a cross between `state` and `cmd`.



  // Instantiate the covergroup
  // cg_axi cg_inst = new();

  initial begin
    // Stimulus here to test...
  end

endmodule
