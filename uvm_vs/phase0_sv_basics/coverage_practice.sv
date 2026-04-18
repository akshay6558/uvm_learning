// Practice: SystemVerilog Assertions and Coverage

module test_assertions;
  bit clk;
  bit req, ack, error;

  // Clock generation
  always #5 clk = ~clk;

  // TODO 1: Write an immediate assertion inside an always_comb block.
  // It should check that 'req' and 'error' are never high at the same time.
  // Use $error to print a message if they are.


  // TODO 2: Write a concurrent assertion property named 'p_ack_delay'.
  // At the posedge of clk, if 'req' goes high, 'ack' must go high exactly 3 cycles later.


  // TODO 3: assert the property 'p_ack_delay'


  // TODO 4: Define a covergroup named 'cg_handshake' @(posedge clk).
  // Add a coverpoint for 'req' and a coverpoint for 'ack'.
  // Add a cross coverage between the two.


  initial begin
    // Instantiate covergroup
    // cg_handshake cg = new();

    // Test stimulus
    #10 req = 1;
    #10 req = 0;
    #20 ack = 1;
    #10 ack = 0;
    $finish;
  end
endmodule
