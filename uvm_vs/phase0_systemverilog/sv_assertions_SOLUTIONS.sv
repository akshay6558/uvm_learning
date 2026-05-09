// SOLUTIONS: Assertions

module tb;
  bit clk;
  bit req;
  bit ack;

  // Clock generation
  always #5 clk = ~clk;

  // 1. Immediate Assertion
  initial begin
    assert (clk == 0) else $error("Clock did not start at 0!");
  end

  // 2. Concurrent Assertion
  property p_req_ack;
    @(posedge clk) req |=> ack;
  endproperty

  assert property (p_req_ack) else $error("ACK did not follow REQ!");

  initial begin
    req = 0; ack = 0;
    #10 req = 1;
    #10 ack = 1; req = 0;
    #10 ack = 0;
    #10 $finish;
  end
endmodule
