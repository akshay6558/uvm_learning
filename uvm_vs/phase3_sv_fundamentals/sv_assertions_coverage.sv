module sv_assertions_coverage;

  bit clk;
  bit req;
  bit ack;
  bit [7:0] address;

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // ==========================================
  // EXERCISE 1: Assertions
  // ==========================================

  // TODO 1: Write a concurrent assertion (SVA property) named 'req_ack_prop'.
  // The property should state:
  // "At every positive edge of clk, if 'req' is high, 'ack' MUST go high on the NEXT cycle."


  // TODO 2: Assert the property. Use 'assert property' and provide an error message if it fails.


  // ==========================================
  // EXERCISE 2: Functional Coverage
  // ==========================================

  class CovTracker;
    bit [1:0] op_mode; // 00: IDLE, 01: READ, 10: WRITE, 11: RESET
    bit [7:0] mem_addr;

    // TODO 3: Define a covergroup named 'cg_ops'
    // - Add a coverpoint for 'op_mode'
    // - Add a coverpoint for 'mem_addr' with two bins: 'low_mem' (0-127) and 'high_mem' (128-255)
    // - Add cross coverage between op_mode and mem_addr.


    function new();
      // TODO 4: Instantiate the covergroup.

    endfunction

    function void sample_data(bit [1:0] mode, bit [7:0] addr);
      this.op_mode = mode;
      this.mem_addr = addr;
      // TODO 5: Call the sample() method on your covergroup.

    endfunction
  endclass

endmodule
