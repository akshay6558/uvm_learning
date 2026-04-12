// -------------------------------------------------------------------
// Practice File: SystemVerilog Assertions & Coverage (SOLUTIONS)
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
      assert(req == 1'b1) else $error("Grant asserted without Request");
    end
  end

  // --- Concurrent Assertions ---
  // TODO 2: Write a property called 'p_req_grant_timing'
  // It should check that if 'req' goes high, 'grant' goes high 1 to 2 cycles later.
  property p_req_grant_timing;
    @(posedge clk) req |=> ##[1:2] grant;
  endproperty

  // TODO 3: Assert the property. If it fails, print a protocol violation error.
  assert property(p_req_grant_timing)
    else $error("Protocol Violation: Grant did not arrive 1-2 cycles after Req");

  // --- Functional Coverage ---
  // TODO 4: Define a covergroup called 'cg_burst' triggered on posedge clk.
  covergroup cg_burst @(posedge clk);
    cp_burst_type: coverpoint burst_type {
      bins fixed = {2'b00};
      bins incr  = {2'b01};
      bins wrap  = {2'b10};
    }
  endgroup

  // TODO 5: Instantiate the covergroup.
  cg_burst cg_inst = new();

endmodule
