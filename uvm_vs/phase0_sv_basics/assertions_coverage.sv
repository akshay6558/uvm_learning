// ====================================================================
// SystemVerilog Assertions & Coverage - Practice File
// ====================================================================
// Goal: Write immediate assertions and define basic covergroups
// ====================================================================

module assertions_coverage_test;

  logic clk;
  logic req, ack;
  logic [3:0] address;

  // Clock generation
  initial clk = 0;
  always #5 clk = ~clk;

  // --------------------------------------------------------
  // 1. Immediate Assertions
  // --------------------------------------------------------
  always_comb begin
    // TODO 1: Write an immediate assertion to check that address is not 4'hF
    // If it fails, print an error message "Address F is reserved!"

  end

  // --------------------------------------------------------
  // 2. Concurrent Assertions
  // --------------------------------------------------------
  // TODO 2: Write a concurrent assertion property 'p_req_ack'
  // It should check that if 'req' is high, 'ack' should be high
  // on the next clock cycle.


  // TODO 3: Assert the property 'p_req_ack' at posedge clk.
  // Add a failure message "Ack did not follow Req!".


  // --------------------------------------------------------
  // 3. Functional Coverage
  // --------------------------------------------------------
  // TODO 4: Define a covergroup 'cg_address'
  // - Trigger it on posedge clk
  // - Add a coverpoint for 'address'
  // - Define bins: 'low' [0:3], 'mid' [4:11], 'high' [12:14]


  // TODO 5: Instantiate the covergroup


  initial begin
    // TODO 6: Drive some test vectors for req, ack, and address to test the assertions and coverage
    // Try to trigger a failure for the assertion and hit various coverage bins.

    #100 $finish;
  end

endmodule
