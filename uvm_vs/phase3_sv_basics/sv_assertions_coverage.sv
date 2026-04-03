// ==============================================================================
// Practice: SystemVerilog Assertions & Coverage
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
    // TODO 1: Write an immediate assertion checking that `state` is never 2'b11

  end

  // Concurrent Assertion
  // TODO 2: Write a property `p_req_ack` that checks if `req` goes high, `ack` must go high 1 to 3 cycles later.


  // TODO 3: Assert the property `p_req_ack` on the positive edge of `clk` with `reset_n` as a disable condition.



  // ==========================================
  // 2. Functional Coverage
  // ==========================================
  // TODO 4: Define a covergroup `cg_fsm`
  // - Trigger it on the positive edge of `clk`
  // - Add a coverpoint for `state` (expect values 0, 1, 2)
  // - Add a coverpoint for `req`
  // - Add a cross coverage between `state` and `req`



  // TODO 5: Instantiate the covergroup


  // Stimulus
  initial begin
    reset_n = 0; req = 0; ack = 0; state = 0;

    // TODO 6: Create an instance of the covergroup `cg_inst` using `new()`


    #10 reset_n = 1;

    @(posedge clk) state = 1; req = 1;
    @(posedge clk) req = 0;
    @(posedge clk) ack = 1; state = 2;
    @(posedge clk) ack = 0; state = 0;

    #20 $finish;
  end

endmodule
