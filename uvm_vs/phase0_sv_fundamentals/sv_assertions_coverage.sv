// ==============================================================================
// SystemVerilog Assertions & Coverage Practice
// ==============================================================================

module test_assert_cov(input logic clk, input logic reset_n);

  logic req;
  logic ack;
  logic [1:0] mode;

  // TODO 1: Write a concurrent assertion checking that when 'req' is high,
  // 'ack' should be high exactly 1 to 3 clock cycles later.
  // The assertion should be checked on the posedge of clk and disabled when reset_n is 0.

  // Your code here


  // TODO 2: Define a covergroup 'cg_mode' that samples the 'mode' signal.
  // It should sample on the posedge of clk.
  // Create coverpoints for all 4 possible values of 'mode'.

  // Your code here


  // Instantiate the covergroup
  // cg_mode cg_inst = new();

endmodule
