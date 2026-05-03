// ============================================================================
// SystemVerilog Assertions Solutions
// ============================================================================

module sv_assertions_solutions;

  bit clk;
  bit req, ack;
  bit [7:0] data;

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // --------------------------------------------------------------------------
  // 1. Immediate Assertions
  // --------------------------------------------------------------------------
  always_comb begin
    // SOLUTION 1
    assert(data !== 8'hXX) else $fatal(1, "Data cannot be X!");
  end

  // --------------------------------------------------------------------------
  // 2. Concurrent Assertions (Properties)
  // --------------------------------------------------------------------------
  // SOLUTION 2
  property p_req_ack;
    @(posedge clk) req |-> ##[1:3] ack;
  endproperty

  // SOLUTION 3
  a_req_ack: assert property(p_req_ack)
    else $error("Assertion failed: req not followed by ack within 1-3 cycles!");

  // Test stimulus
  initial begin
    req = 0; ack = 0; data = 8'h00;
    @(posedge clk);

    // Valid case
    req = 1;
    @(posedge clk);
    req = 0;
    @(posedge clk);
    ack = 1;
    @(posedge clk);
    ack = 0;

    // Invalid case (Ack too late)
    #20;
    req = 1;
    @(posedge clk);
    req = 0;
    #40; // Wait too long
    ack = 1;

    #20 $finish;
  end

endmodule
