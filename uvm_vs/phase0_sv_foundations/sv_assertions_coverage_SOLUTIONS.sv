// Solution File: SystemVerilog Assertions and Coverage

module test_assertions_coverage(input clk, input reset);

  bit req;
  bit ack;
  bit [1:0] state;

  // ==========================================
  // Assertions
  // ==========================================
  // SOLUTION 1: Concurrent assertion
  property req_ack_prop;
    @(posedge clk) disable iff (reset)
      req |-> ##[1:3] ack;
  endproperty

  assert_req_ack: assert property (req_ack_prop)
    else $error("Assertion failed: ack did not assert within 1-3 cycles of req");

  // ==========================================
  // Coverage
  // ==========================================
  // SOLUTION 2: Covergroup definition
  covergroup cg_state_machine @(posedge clk);
    cp_state: coverpoint state {
      bins s0 = {2'b00};
      bins s1 = {2'b01};
      bins s2 = {2'b10};
      ignore_bins s3 = {2'b11};
    }
  endgroup

  // SOLUTION 3: Instantiate covergroup
  cg_state_machine cg_inst;

  initial begin
    $display("--- Testing Assertions and Coverage (Structural) ---");
    cg_inst = new();
  end

endmodule
