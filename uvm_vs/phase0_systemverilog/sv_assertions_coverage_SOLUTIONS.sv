// Solution File: SV Assertions and Coverage

module tb_assert_cover_SOLUTIONS;
  logic clk = 0;
  logic req, ack;
  logic [1:0] mode;

  // Clock generation
  always #5 clk = ~clk;

  // ---------------------------------------------------------
  // TODO 1: Concurrent Assertion
  // ---------------------------------------------------------
  property p_handshake;
    @(posedge clk) req |=> ack;
  endproperty

  a_handshake: assert property (p_handshake)
    else $error("Handshake violation: ack did not follow req");

  // ---------------------------------------------------------
  // TODO 2: Functional Coverage
  // ---------------------------------------------------------
  covergroup cg_fsm @(posedge clk);
    cp_mode: coverpoint mode {
      bins IDLE   = {0};
      bins ACTIVE = {1};
      bins WAIT   = {2};
      // 3 is ignored implicitly or can be explicitly ignored
    }
  endgroup

  // Instantiate the covergroup
  cg_fsm cg_inst = new();

  initial begin
    req = 0; ack = 0; mode = 0;
    #10 req = 1; mode = 1;
    #10 ack = 1; req = 0; mode = 2;
    #20 $finish;
  end

endmodule
