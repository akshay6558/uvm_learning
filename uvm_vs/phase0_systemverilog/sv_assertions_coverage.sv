// SystemVerilog Assertions & Coverage Practice

module test_assertions_coverage;

  logic clk = 0;
  logic req, ack;
  logic [3:0] state;

  // Clock generation
  always #5 clk = ~clk;

  // --- Assertions ---

  // TODO 1: Write an IMMEDIATE assertion inside an always block.
  // - Trigger on posedge clk.
  // - Check that 'state' is never exactly 4'hF.
  // - Print an error message if it fails.

  // TODO 2: Write a CONCURRENT assertion.
  // - Trigger on posedge clk.
  // - Check that if 'req' is high, 'ack' goes high within 1 to 3 clock cycles.
  // - Use a property block.


  // --- Coverage ---

  // TODO 3: Define a covergroup named 'cg_state_transitions'
  // - Trigger on posedge clk.
  // - Add a coverpoint for 'state'.
  // - Add bins for specific states: IDLE(0), REQ(1), WAIT(2), ACK(3).
  // - (Optional Challenge) Add a transition bin from REQ to ACK.


  // Instantiate covergroup
  // cg_state_transitions cg_inst;

  initial begin
    // cg_inst = new(); // Initialize covergroup

    // Stimulus generation
    req = 0; ack = 0; state = 0;

    @(posedge clk);
    req = 1; state = 1; // REQ

    @(posedge clk);
    req = 0; state = 2; // WAIT

    @(posedge clk);
    ack = 1; state = 3; // ACK

    @(posedge clk);
    ack = 0; state = 0; // IDLE

    // Induce a failure for the assertion
    @(posedge clk);
    req = 1;
    // Notice ack doesn't assert within 3 cycles

    #50;
    $display("Test finished.");
    $finish;
  end

endmodule
