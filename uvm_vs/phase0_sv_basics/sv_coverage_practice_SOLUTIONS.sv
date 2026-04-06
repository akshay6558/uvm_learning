// Phase 0: SV Coverage & Assertions Practice - SOLUTIONS

module sv_coverage_practice_SOLUTIONS;

  logic clk;
  logic valid;
  logic ready;
  logic [1:0] mode;

  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // Solution 1
  property valid_ready_prop;
    @(posedge clk) valid |=> ready;
  endproperty

  // Solution 2
  assert property (valid_ready_prop)
    else $error("Assertion Failed: Ready did not follow Valid!");

  // 2. Coverage
  class CoverageCollector;
    logic [1:0] sample_mode;

    // Solution 3
    covergroup cg_mode;
      cp_mode: coverpoint sample_mode {
        bins idle  = {0};
        bins read  = {1};
        bins write = {2};
      }
    endgroup

    function new();
      // Solution 4
      cg_mode = new();
    endfunction

    function void sample_data(logic [1:0] m);
      sample_mode = m;
      // Solution 5
      cg_mode.sample();
    endfunction
  endclass

  initial begin
    CoverageCollector cov = new();
    valid = 0; ready = 0; mode = 0;

    @(posedge clk);

    // Pass case
    valid = 1; mode = 1; cov.sample_data(mode);
    @(posedge clk);
    valid = 0; ready = 1;
    @(posedge clk);
    ready = 0;

    // Fail case
    valid = 1; mode = 2; cov.sample_data(mode);
    @(posedge clk);
    valid = 0; ready = 0;
    @(posedge clk);

    $display("Test complete. (Note: One assertion failure is expected here)");
    $finish;
  end

endmodule
