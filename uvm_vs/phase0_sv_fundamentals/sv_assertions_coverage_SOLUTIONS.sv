// ==============================================================================
// SystemVerilog Assertions & Coverage Practice - SOLUTIONS
// ==============================================================================

module test_assert_cov(input logic clk, input logic reset_n);

  logic req;
  logic ack;
  logic [1:0] mode;

  // TODO 1: Write a concurrent assertion checking that when 'req' is high,
  // 'ack' should be high exactly 1 to 3 clock cycles later.
  // The assertion should be checked on the posedge of clk and disabled when reset_n is 0.

  property p_req_ack;
    @(posedge clk) disable iff (!reset_n)
      req |-> ##[1:3] ack;
  endproperty

  assert_req_ack: assert property(p_req_ack)
    else $error("Req asserted without Ack within 1-3 cycles!");


  // TODO 2: Define a covergroup 'cg_mode' that samples the 'mode' signal.
  // It should sample on the posedge of clk.
  // Create coverpoints for all 4 possible values of 'mode'.

  covergroup cg_mode @(posedge clk);
    cp_mode: coverpoint mode {
      bins mode_0 = {2'b00};
      bins mode_1 = {2'b01};
      bins mode_2 = {2'b10};
      bins mode_3 = {2'b11};
    }
  endgroup

  // Instantiate the covergroup
  cg_mode cg_inst = new();

endmodule
