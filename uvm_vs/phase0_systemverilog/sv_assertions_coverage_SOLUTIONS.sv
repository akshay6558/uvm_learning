// sv_assertions_coverage_SOLUTIONS.sv
// Solution File: Assertions and Coverage

module test_assert_cov(input logic clk, input logic req, input logic ack, input logic [7:0] addr);

  // ==========================================
  // Assertions
  // ==========================================

  // Solution 1
  always_ff @(posedge clk) begin
    assert(addr !== 8'hFF) else $error("Address is 0xFF, which is forbidden!");
  end

  // Solution 2
  property req_ack_prop;
    @(posedge clk) req |=> ack; // |=> implies a 1-clock cycle delay
  endproperty

  // Solution 3
  assert property (req_ack_prop) else $error("Protocol Violation: ACK did not follow REQ!");


  // ==========================================
  // Functional Coverage
  // ==========================================

  // Solution 4
  covergroup cg_bus @(posedge clk);
    cp_addr: coverpoint addr {
      bins low = {[0:127]};
      bins high = {[128:254]};
      illegal_bins ill = {255};
    }
    cp_req: coverpoint req;

    cx_req_addr: cross cp_req, cp_addr;
  endgroup

  // Solution 5
  cg_bus cg_inst;

  initial begin
    // Solution 6
    cg_inst = new();
  end

endmodule
