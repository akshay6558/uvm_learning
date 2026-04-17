module sv_assertions_coverage;

  bit clk;
  bit req;
  bit ack;
  bit [7:0] addr;

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // ==========================================
  // PART 1: Assertions
  // ==========================================

  // TODO 1: Write an immediate assertion that checks if 'addr' is not unknown (not X).
  // Place this inside an always_comb block.


  // TODO 2: Write a concurrent property named 'req_ack_prop'.
  // It should check that if 'req' is high, 'ack' must be high exactly 2 clock cycles later.

  // TODO 3: Write an assert statement for 'req_ack_prop'.

  // ==========================================
  // PART 2: Coverage
  // ==========================================

  class axi_transaction;
    rand bit [7:0] t_addr;
    rand bit       t_write;

    // TODO 4: Define a covergroup named 'cg_axi'.
    // Inside it, define a coverpoint for 't_addr' with two bins:
    // - "low_range" for values 0 to 127
    // - "high_range" for values 128 to 255

    // TODO 5: Define a coverpoint for 't_write'.

    // TODO 6: Define a cross coverage between 't_addr' and 't_write'.

    // TODO 7: Don't forget to instantiate the covergroup in the class constructor!
  endclass

endmodule
