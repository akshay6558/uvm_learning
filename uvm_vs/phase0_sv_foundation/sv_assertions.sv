// Phase 0: SystemVerilog Assertions & Coverage Practice
// Topic: SVA, Covergroups, Coverpoints

module sv_assertions_practice;
  bit clk;
  bit req;
  bit ack;
  bit [7:0] data;

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // Task 1: Concurrent Assertion (SVA)
  // TODO: Write a property `p_req_ack` that checks:
  // If `req` is high, then `ack` must go high within 1 to 3 clock cycles.

  // TODO: Assert the property `p_req_ack` on the positive edge of `clk`.

  // Task 2: Functional Coverage
  // TODO: Define a covergroup named `cg_protocol` with the clock as the sampling event.
  // Add a coverpoint for the `req` signal.
  // Add a coverpoint for the `data` signal with explicit bins:
  // - bin `low` for values 0 to 63
  // - bin `med` for values 64 to 127
  // - bin `high` for values 128 to 255

  // TODO: Instantiate the covergroup.

  initial begin
    // TODO: Create the covergroup instance here.

    // Stimulus (for demonstration)
    req = 0; ack = 0; data = 0;
    @(posedge clk);
    req = 1; data = 42;
    @(posedge clk);
    req = 0;
    @(posedge clk);
    ack = 1;
    @(posedge clk);
    ack = 0;

    #100 $finish;
  end

endmodule
