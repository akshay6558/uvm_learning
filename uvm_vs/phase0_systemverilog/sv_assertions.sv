// Practice: Assertions

module tb;
  bit clk;
  bit req;
  bit ack;

  // Clock generation
  always #5 clk = ~clk;

  // 1. Immediate Assertion
  // TODO: Create an initial block
  // TODO: Inside it, write an immediate assertion that checks if clk == 0 at time 0

  // 2. Concurrent Assertion
  // TODO: Write a property named `p_req_ack`
  // TODO: The property should state that if `req` is high on a posedge of clk,
  //       `ack` must be high on the NEXT posedge of clk.
  // TODO: Assert the property

  initial begin
    req = 0; ack = 0;
    #10 req = 1;
    #10 ack = 1; req = 0;
    #10 ack = 0;
    #10 $finish;
  end
endmodule
