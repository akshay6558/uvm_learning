module sv_coverage_practice;
  logic clk;
  logic [3:0] addr;
  logic [7:0] data;

  // 1. Covergroups
  // TODO: Define a covergroup 'cg_basic' sampling at 'posedge clk'.
  // TODO: Add a coverpoint for 'addr'
  // TODO: Add a coverpoint for 'data'

  // 2. Coverpoints with Bins
  // TODO: Define a covergroup 'cg_detailed' using manual sampling (no clock).
  // TODO: Add a coverpoint for 'addr' with bins 'low' [0:7] and 'high' [8:15].
  // TODO: Add a coverpoint for 'data' with bins 'zero' {0}, 'max' {255}, and 'others' default.
  // TODO: Ignore data value 128 using 'ignore_bins'.

  // 3. Cross Coverage
  // TODO: Define a covergroup 'cg_cross' sampling at 'posedge clk'.
  // TODO: Add coverpoints for 'addr' and 'data'.
  // TODO: Add a cross coverage between 'addr' and 'data'.

  initial begin
    // 4. Instantiation
    // TODO: Instantiate the covergroups defined above.
  end

endmodule