module sv_assertions_coverage_SOLUTIONS;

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

  // SOLUTION 1: Property and Assertion
  property p_valid_stable;
    @(posedge clk) disable iff (!reset_n)
    (valid && !ready) |=> valid;
  endproperty

  a_valid_stable: assert property(p_valid_stable)
    else $error("Protocol Violation: Valid dropped before Ready!");

  // ============================================================================
  // Task 2: Functional Coverage
  // ============================================================================

  // SOLUTION 2: Covergroup
  covergroup cg_axi @(posedge clk);
    cp_burst: coverpoint burst_type {
      bins fixed = {2'b00};
      bins incr  = {2'b01};
      bins wrap  = {2'b10};
      ignore_bins reserved = {2'b11};
    }
  endgroup

  // Instantiate the covergroup
  cg_axi cg_inst = new();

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

    @(posedge clk);
    valid = 0; // THIS WILL TRIGGER THE ASSERTION FAILURE (Expected!)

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
