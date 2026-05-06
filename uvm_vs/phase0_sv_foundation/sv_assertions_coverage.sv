// SystemVerilog Assertions and Coverage Practice

module test_assert_cover;
  bit clk;
  bit req;
  bit ack;

  // Clock generation
  always #5 clk = ~clk;

  // TODO 1: Write an Immediate Assertion inside an initial block
  // Assert that if req is 1, ack must be 0 initially.
  initial begin
    req = 0; ack = 0;
    // ... immediate assertion here ...
  end

  // TODO 2: Write a Concurrent Assertion using a property
  // Assert that if 'req' goes high, 'ack' must go high exactly 1 to 3 clock cycles later

  // property p_req_ack;
  //   ...
  // endproperty
  // assert property (p_req_ack) else $error("Ack did not follow Req!");

  // TODO 3: Define a Covergroup
  // Create a covergroup 'cg_signals' with coverpoints for 'req' and 'ack'
  // Add a cross coverage between 'req' and 'ack'


  // Instantiate covergroup
  // cg_signals cg_inst = new();

  // Stimulus
  initial begin
    #10 req = 1;
    #10 ack = 1;
    // cg_inst.sample();

    #10 req = 0;
    #10 ack = 0;
    // cg_inst.sample();

    $finish;
  end
endmodule
