// -------------------------------------------------------------------
// Practice File: SystemVerilog Assertions & Coverage
// -------------------------------------------------------------------

module tb_assertions;
  logic clk = 0;
  logic req, grant;
  logic [1:0] burst_type;

  always #5 clk = ~clk;

  // --- Immediate Assertions ---
  always_ff @(posedge clk) begin
    if (grant) begin
      // TODO 1: Write an immediate assertion checking that 'req' is also high when 'grant' is high.
      // If it fails, print $error("Grant asserted without Request").
    end
  end

  // --- Concurrent Assertions ---
  // TODO 2: Write a property called 'p_req_grant_timing'
  // It should check that if 'req' goes high, 'grant' goes high 1 to 2 cycles later.

  // TODO 3: Assert the property. If it fails, print a protocol violation error.

  // --- Functional Coverage ---
  // TODO 4: Define a covergroup called 'cg_burst' triggered on posedge clk.
  // Add a coverpoint for 'burst_type' with bins for fixed (2'b00), incr (2'b01), and wrap (2'b10).


  // TODO 5: Instantiate the covergroup.

endmodule
