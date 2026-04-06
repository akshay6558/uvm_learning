// Phase 0: SV Coverage & Assertions Practice
// Goal: Implement covergroups and a concurrent assertion

module sv_coverage_practice;

  logic clk;
  logic valid;
  logic ready;
  logic [1:0] mode; // 0=IDLE, 1=READ, 2=WRITE

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // 1. Assertions
  // TODO 1: Write a concurrent property verifying that when valid is high,
  // ready MUST go high in the NEXT clock cycle.
  // ...

  // TODO 2: Assert the property
  // ...

  // 2. Coverage
  class CoverageCollector;
    logic [1:0] sample_mode;

    // TODO 3: Define a covergroup 'cg_mode'
    // Create a coverpoint for 'sample_mode' with three bins:
    // bin 'idle' for value 0
    // bin 'read' for value 1
    // bin 'write' for value 2
    // ...

    function new();
      // TODO 4: Instantiate the covergroup
      // ...
    endfunction

    function void sample_data(logic [1:0] m);
      sample_mode = m;
      // TODO 5: Call sample() on the covergroup
      // ...
    endfunction
  endclass

  // Stimulus
  initial begin
    CoverageCollector cov = new();
    valid = 0; ready = 0; mode = 0;

    @(posedge clk);

    // Test Assertion (Should pass)
    valid = 1; mode = 1; cov.sample_data(mode);
    @(posedge clk);
    valid = 0; ready = 1;
    @(posedge clk);
    ready = 0;

    // Test Assertion (Should fail)
    valid = 1; mode = 2; cov.sample_data(mode);
    @(posedge clk);
    valid = 0; ready = 0; // ready fails to go high
    @(posedge clk);

    $display("Test complete.");
    $finish;
  end

endmodule
