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

  // SOLUTION 1:
  property req_ack_prop;
    @(posedge clk) req |=> ack;
  endproperty

  // SOLUTION 2:
  assert_req_ack: assert property (req_ack_prop)
    else $error("Assertion Failed: 'req' was not followed by 'ack' on the next cycle!");


  // ==========================================
  // EXERCISE 2: Functional Coverage
  // ==========================================

  class CovTracker;
    bit [1:0] op_mode; // 00: IDLE, 01: READ, 10: WRITE, 11: RESET
    bit [7:0] mem_addr;

    // SOLUTION 3:
    covergroup cg_ops;
      cp_op: coverpoint op_mode;

      cp_addr: coverpoint mem_addr {
        bins low_mem = {[0:127]};
        bins high_mem = {[128:255]};
      }

      cross_op_addr: cross cp_op, cp_addr;
    endgroup

    function new();
      // SOLUTION 4:
      cg_ops = new();
    endfunction

    function void sample_data(bit [1:0] mode, bit [7:0] addr);
      this.op_mode = mode;
      this.mem_addr = addr;
      // SOLUTION 5:
      cg_ops.sample();
    endfunction
  endclass

endmodule
