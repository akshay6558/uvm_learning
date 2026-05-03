// ============================================================================
// SystemVerilog Assertions Practice
// ============================================================================
// Objective: Write basic Immediate and Concurrent assertions.
// ============================================================================

module sv_assertions_practice;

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
    // TODO 1: Write an immediate assertion checking that 'data' is not equal to 8'hXX.
    // If it fails, print a fatal error message.

  end

  // --------------------------------------------------------------------------
  // 2. Concurrent Assertions (Properties)
  // --------------------------------------------------------------------------
  // TODO 2: Declare a property 'p_req_ack' that checks:
  // If 'req' goes high, then 1 to 3 clock cycles later, 'ack' must go high.


  // TODO 3: Assert the property 'p_req_ack' using a concurrent assertion statement.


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
