// ====================================================================
// SystemVerilog Assertions & Coverage - Solutions File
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
    // Check that address is not F (reserved)
    check_addr: assert (address != 4'hF) else
      $error("Address F is reserved!");
  end

  // --------------------------------------------------------
  // 2. Concurrent Assertions
  // --------------------------------------------------------
  // Property: req followed by ack next cycle
  property p_req_ack;
    @(posedge clk) req |=> ack;
  endproperty

  // Assert the property
  assert_req_ack: assert property (p_req_ack) else
    $error("Ack did not follow Req!");

  // --------------------------------------------------------
  // 3. Functional Coverage
  // --------------------------------------------------------
  covergroup cg_address @(posedge clk);
    cp_addr: coverpoint address {
      bins low = {[0:3]};
      bins mid = {[4:11]};
      bins high = {[12:14]};
      // 15 (F) is ignored/illegal as per assertion
    }
  endcovergroup

  // Instantiate the covergroup
  cg_address cg_inst = new();

  initial begin
    $display("Starting tests...");

    // Normal operation
    req = 1; address = 4'h2;
    #10;
    req = 0; ack = 1;
    #10;

    // Trigger assertion failure (req without ack)
    ack = 0; req = 1; address = 4'h8;
    #10;
    req = 0; ack = 0; // Fail!
    #10;

    // Trigger immediate assertion failure (address F)
    req = 1; ack = 1; address = 4'hF; // Fail!
    #10;

    $display("Test complete. Check logs for assertion errors.");
    $finish;
  end

endmodule
