// SystemVerilog Assertions & Coverage Solutions

module test_assertions_coverage;

  logic clk = 0;
  logic req, ack;
  logic [3:0] state;

  // Clock generation
  always #5 clk = ~clk;

  // --- Assertions ---

  // SOLUTION 1: Write an IMMEDIATE assertion
  always @(posedge clk) begin
    assert (state != 4'hF) else
      $error("State reached invalid value 4'hF at time %0t", $time);
  end

  // SOLUTION 2: Write a CONCURRENT assertion
  property p_req_ack;
    @(posedge clk) req |-> ##[1:3] ack;
  endproperty

  assert_req_ack: assert property (p_req_ack)
    $display("Req-Ack Handshake Passed at %0t", $time);
  else
    $error("Req-Ack Handshake Failed at %0t", $time);


  // --- Coverage ---

  // SOLUTION 3: Define a covergroup
  covergroup cg_state_transitions @(posedge clk);
    cp_state: coverpoint state {
      bins IDLE = {0};
      bins REQ  = {1};
      bins WAIT = {2};
      bins ACK  = {3};
      bins others = default;

      // Optional challenge: Transition bin
      bins req_to_ack = (1 => 2 => 3); // REQ -> WAIT -> ACK sequence
    }
  endgroup


  // Instantiate covergroup
  cg_state_transitions cg_inst;

  initial begin
    cg_inst = new(); // Initialize covergroup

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
