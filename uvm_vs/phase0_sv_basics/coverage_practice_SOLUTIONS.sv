// Practice: SystemVerilog Assertions and Coverage - SOLUTIONS

module test_assertions;
  bit clk;
  bit req, ack, error;

  // Clock generation
  always #5 clk = ~clk;

  // 1. Immediate assertion
  always_comb begin
    assert(!(req && error)) else $error("req and error cannot be high together!");
  end

  // 2. Concurrent assertion property
  property p_ack_delay;
    @(posedge clk) req |=> ##2 ack; // ##2 because |=> implies 1 cycle delay
    // OR: @(posedge clk) req |-> ##3 ack;
  endproperty

  // 3. Assert property
  assert property (p_ack_delay) else $error("Ack did not arrive in 3 cycles!");

  // 4. Covergroup
  covergroup cg_handshake @(posedge clk);
    cp_req: coverpoint req;
    cp_ack: coverpoint ack;
    cross_req_ack: cross cp_req, cp_ack;
  endgroup

  initial begin
    cg_handshake cg = new();

    // Test stimulus
    #10 req = 1;
    #10 req = 0;
    #20 ack = 1;
    #10 ack = 0;
    $finish;
  end
endmodule
