// SystemVerilog Assertions and Coverage - SOLUTIONS

module test_assert_cover;
  bit clk;
  bit req;
  bit ack;

  always #5 clk = ~clk;

  initial begin
    req = 0; ack = 0;
    // TODO 1: Immediate Assertion
    assert(req == 0 || ack == 0) else $error("Initial state invalid!");
  end

  // TODO 2: Concurrent Assertion
  property p_req_ack;
    @(posedge clk) req |-> ##[1:3] ack;
  endproperty

  assert property (p_req_ack) else $error("Ack did not follow Req!");

  // TODO 3: Covergroup
  covergroup cg_signals @(posedge clk);
    cp_req: coverpoint req;
    cp_ack: coverpoint ack;
    cross cp_req, cp_ack;
  endgroup

  cg_signals cg_inst = new();

  initial begin
    #10 req = 1;
    #10 ack = 1;

    #10 req = 0;
    #10 ack = 0;

    #20;
    $display("Coverage: %0f%%", cg_inst.get_coverage());
    $finish;
  end
endmodule
