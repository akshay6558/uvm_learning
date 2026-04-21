// sv_assertions_coverage.sv

// ==========================================
// Assertions and Coverage
// ==========================================

module test_assertions_coverage;
  logic clk = 0;
  logic req, ack;

  // Clock generation
  always #5 clk = ~clk;

  // --- Assertions ---

  // TODO 1: Write an immediate assertion inside an `always_comb` block
  // that checks `req` and `ack` are never high at the exact same time.
  // Use `$error` to print a message if the assertion fails.

  // TODO 2: Write a concurrent assertion (using a `property`)
  // named `p_req_ack` that checks:
  // If `req` is high on a rising clock edge, `ack` must be high
  // within 1 to 3 clock cycles later.
  // Bind the property to an assertion named `assert_req_ack`.


  // --- Coverage ---

  logic [1:0] state;
  logic ready;

  // TODO 3: Define a `covergroup` named `cg_fsm`
  // that samples on the positive edge of `clk`.
  // - Add a `coverpoint` for `state`
  // - Add a `coverpoint` for `ready`
  // - Add a `cross` coverage between `state` and `ready`

  // TODO 4: Instantiate the covergroup and call `new()` in an initial block

  initial begin
    // Test stimulus here
    #100 $finish;
  end
endmodule
