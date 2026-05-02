// SOLUTION: Assertions and Functional Coverage

module test_assertions_coverage(input clk, input reset, input valid, input [7:0] data);

  // --- SVA (SystemVerilog Assertions) ---

  // Property Definition
  property p_valid_data;
    @(posedge clk) disable iff(reset)
      valid |-> (data != 8'h00);
  endproperty

  // Asserting the property
  assert_valid_data: assert property (p_valid_data)
    else $error("Assertion Failed: Data is zero when valid is high!");

  // --- Functional Coverage ---

  // Covergroup Definition
  covergroup cg_data @(posedge clk);

    // Coverpoint for valid
    cp_valid: coverpoint valid {
      bins active = {1};
      bins inactive = {0};
    }

    // Coverpoint for data
    cp_data: coverpoint data {
      bins low = {[0:63]};
      bins mid = {[64:127]};
      bins high = {[128:255]};
    }

    // Cross coverage
    cross_valid_data: cross cp_valid, cp_data;

  endgroup

  // Covergroup Instantiation
  cg_data cg_inst;

  initial begin
    cg_inst = new();
  end

endmodule
