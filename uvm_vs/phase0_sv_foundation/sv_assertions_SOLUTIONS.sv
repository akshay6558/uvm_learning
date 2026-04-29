// SystemVerilog Assertions Solutions

module test_assertions (
  input logic clk,
  input logic req,
  input logic gnt
);

  // --- Immediate Assertions ---
  // SOLUTION 1: Immediate Assertion
  always_comb begin
    req_gnt_mutex: assert (!(req && gnt))
      else $error("Violation: req and gnt are both high!");
  end

  // --- Concurrent Assertions ---
  // SOLUTION 2: Concurrent property
  property req_gnt_prop;
    @(posedge clk) req |-> ##[1:3] gnt;
  endproperty

  // SOLUTION 3: Assert the property
  assert_req_gnt: assert property (req_gnt_prop)
    else $error("Concurrent Assertion Failed: req was not followed by gnt within 1-3 cycles");

endmodule
