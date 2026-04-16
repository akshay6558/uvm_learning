module sv_assertions_coverage;

  bit clk;
  bit reset_n;
  bit valid;
  bit ready;
  bit [1:0] burst_type;

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // ============================================================================
  // Task 1: Concurrent Assertions
  // ============================================================================

  // TODO 1: Write a concurrent property named 'p_valid_stable'
  // - It should check that if 'valid' is high and 'ready' is low,
  //   then 'valid' MUST remain high on the next clock cycle.
  // - Use the property to create an assertion named 'a_valid_stable'.

  // property p_valid_stable; ...

  // ============================================================================
  // Task 2: Functional Coverage
  // ============================================================================

  // TODO 2: Define a covergroup named 'cg_axi' sampled at posedge clk.
  // - Inside, create a coverpoint for 'burst_type'.
  // - Define specific bins for FIXED (00), INCR (01), and WRAP (10).
  // - Ignore the 11 case.

  // covergroup cg_axi @(posedge clk); ...

  // Instantiate the covergroup
  // cg_axi cg_inst = new();

  initial begin
    reset_n = 0;
    valid = 0;
    ready = 0;
    burst_type = 2'b00;
    #15 reset_n = 1;

    // Stimulus to test assertion
    @(posedge clk);
    valid = 1;
    burst_type = 2'b01; // INCR

    @(posedge clk); // valid is 1, ready is 0. Next cycle valid MUST be 1.
    valid = 0; // -> THIS SHOULD TRIGGER AN ASSERTION FAILURE!

    @(posedge clk);
    valid = 1;
    ready = 1;
    burst_type = 2'b10; // WRAP

    @(posedge clk);
    valid = 0;
    ready = 0;

    #20 $finish;
  end

endmodule
