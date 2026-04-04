// Phase 0: SV Assertions and Coverage Practice

module tb;
  logic clk = 0;
  logic req = 0;
  logic ack = 0;
  logic [1:0] mode = 0; // 0=Read, 1=Write, 2=Idle

  always #5 clk = ~clk;

  // --- Assertions ---

  // TODO 1: Write a concurrent property `req_ack_p`.
  // The property should state: On the posedge of clk, if `req` is high,
  // then `ack` MUST go high exactly 2 clock cycles later.

  // TODO 2: Assert the property `req_ack_p`. Use $display to print "Pass" on success, and $error to print "Fail" on failure.


  // --- Functional Coverage ---

  // TODO 3: Define a covergroup `cg_axi`.
  // - Add a coverpoint for `req`.
  // - Add a coverpoint for `mode` with bins: `read` (0), `write` (1), `idle` (2, 3).
  // - Add a cross coverage between `req` and `mode`.


  // TODO 4: Instantiate the covergroup.

  initial begin
    // TODO 5: Call the sample() method of the covergroup whenever `req` or `mode` changes.
    // (For this practice file, just call it once manually in this initial block).

    // Stimulus
    @(posedge clk); req = 1; mode = 0;
    @(posedge clk); req = 0;
    @(posedge clk); ack = 1;
    @(posedge clk); ack = 0;

    #50 $finish;
  end
endmodule
