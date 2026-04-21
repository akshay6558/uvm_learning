// sv_assertions_coverage_SOLUTIONS.sv

// ==========================================
// Assertions and Coverage - SOLUTIONS
// ==========================================

module test_assertions_coverage;
  logic clk = 0;
  logic req, ack;

  // Clock generation
  always #5 clk = ~clk;

  // --- Assertions ---

  // TODO 1: Write an immediate assertion inside an `always_comb` block
  always_comb begin
    assert (!(req && ack)) else $error("Immediate Assertion Failed: req and ack are both high!");
  end

  // TODO 2: Write a concurrent assertion (using a `property`)
  property p_req_ack;
    @(posedge clk) req |-> ##[1:3] ack;
  endproperty

  assert_req_ack: assert property (p_req_ack)
    else $error("Concurrent Assertion Failed: ack did not follow req within 1-3 cycles!");


  // --- Coverage ---

  logic [1:0] state;
  logic ready;

  // TODO 3: Define a `covergroup` named `cg_fsm`
  covergroup cg_fsm @(posedge clk);
    cp_state: coverpoint state;
    cp_ready: coverpoint ready;
    cross_state_ready: cross cp_state, cp_ready;
  endgroup

  // TODO 4: Instantiate the covergroup and call `new()` in an initial block
  cg_fsm cg_inst;

  initial begin
    cg_inst = new();

    // Stimulus for coverage and assertions
    req = 0; ack = 0; state = 0; ready = 0;

    #10 req = 1; state = 1;
    #10 req = 0; ack = 1; ready = 1; // Ack happens 1 cycle later
    #10 ack = 0; state = 2;

    #10 req = 1; state = 3; ready = 0;
    #30 ack = 1; // Ack happens 3 cycles later

    #20 $finish;
  end
endmodule
