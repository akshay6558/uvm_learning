// ==============================================================================
// SOLUTION: SystemVerilog Assertions & Coverage
// Objective: Write basic assertions and define a covergroup
// ==============================================================================

module sv_assertions_coverage_tb;

  bit clk;
  bit reset_n;
  bit req;
  bit ack;
  bit [1:0] state;

  // Clock Generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // ==========================================
  // 1. Assertions
  // ==========================================
  // Immediate Assertion
  always_comb begin
    // SOLUTION 1: Immediate assertion
    if (reset_n) begin
      assert (state != 2'b11) else $error("Immediate Assertion Failed: Invalid state 2'b11 reached!");
    end
  end

  // Concurrent Assertion
  // SOLUTION 2: Property definition
  property p_req_ack;
    @(posedge clk) disable iff (!reset_n)
    req |-> ##[1:3] ack;
  endproperty

  // SOLUTION 3: Assert the property
  assert_req_ack: assert property (p_req_ack)
    $display("T=%0t: Assertion Passed - ACK received in time", $time);
  else
    $error("T=%0t: Assertion Failed - ACK not received within 3 cycles of REQ", $time);


  // ==========================================
  // 2. Functional Coverage
  // ==========================================
  // SOLUTION 4: Covergroup definition
  covergroup cg_fsm @(posedge clk);

    // Coverpoint for state
    cp_state: coverpoint state {
      bins s0 = {0};
      bins s1 = {1};
      bins s2 = {2};
      illegal_bins s3 = {3}; // Mark 3 as illegal
    }

    // Coverpoint for req
    cp_req: coverpoint req {
      bins req_low = {0};
      bins req_high = {1};
    }

    // Cross coverage
    cross_state_req: cross cp_state, cp_req;

  endgroup

  // SOLUTION 5: Covergroup declaration
  cg_fsm cg_inst;

  // Stimulus
  initial begin
    reset_n = 0; req = 0; ack = 0; state = 0;

    // SOLUTION 6: Covergroup instantiation
    cg_inst = new();

    #10 reset_n = 1;

    $display("--- Starting Stimulus ---");
    @(posedge clk) state = 1; req = 1;
    @(posedge clk) req = 0;
    @(posedge clk) ack = 1; state = 2;
    @(posedge clk) ack = 0; state = 0;

    #20;
    $display("--- Simulation Complete ---");
    $display("Coverage = %0.2f%%", cg_inst.get_inst_coverage());
    $finish;
  end

endmodule
