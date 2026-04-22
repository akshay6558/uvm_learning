// sv_assertions_coverage.sv
// Practice File: Assertions and Coverage

module test_assert_cov(input logic clk, input logic req, input logic ack, input logic [7:0] addr);

  // ==========================================
  // Assertions
  // ==========================================

  // TODO 1: Write an immediate assertion inside an always_ff block
  // that checks if 'addr' is never 8'hFF.
  always_ff @(posedge clk) begin
    // write assertion here
  end

  // TODO 2: Write a property named 'req_ack_prop'
  // Rule: If 'req' is HIGH, then 'ack' must go HIGH on the exactly next clock cycle.


  // TODO 3: Write a concurrent assertion using the property 'req_ack_prop'
  // Print a custom error message if it fails.


  // ==========================================
  // Functional Coverage
  // ==========================================

  // TODO 4: Define a covergroup named 'cg_bus' sampled at posedge clk.
  // - Add a coverpoint for 'addr' with bins for 'low' (0-127) and 'high' (128-254), and 'illegal' (255)
  // - Add a coverpoint for 'req'
  // - Add a cross coverage between the 'addr' and 'req' coverpoints


  // TODO 5: Instantiate the covergroup
  // cg_bus cg_inst;

  initial begin
    // TODO 6: Construct the covergroup instance
    // cg_inst = new();
  end

endmodule
