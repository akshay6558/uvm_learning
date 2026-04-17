module sv_assertions_coverage_SOLUTIONS;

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

  // SOLUTION 1: Immediate assertion
  always_comb begin
    assert (addr !== 8'bX) else $error("Address is unknown!");
  end

  // SOLUTION 2: Concurrent property
  property req_ack_prop;
    @(posedge clk) req |-> ##2 ack;
  endproperty

  // SOLUTION 3: Assert statement
  assert property (req_ack_prop) else $error("ACK did not arrive 2 cycles after REQ!");

  // ==========================================
  // PART 2: Coverage
  // ==========================================

  class axi_transaction;
    rand bit [7:0] t_addr;
    rand bit       t_write;

    // SOLUTION 4-6: Covergroup definition
    covergroup cg_axi;
      cp_addr: coverpoint t_addr {
        bins low_range = {[0:127]};
        bins high_range = {[128:255]};
      }

      cp_write: coverpoint t_write;

      cross_addr_write: cross cp_addr, cp_write;
    endgroup

    // SOLUTION 7: Instantiation in constructor
    function new();
      cg_axi = new();
    endfunction

  endclass

endmodule
