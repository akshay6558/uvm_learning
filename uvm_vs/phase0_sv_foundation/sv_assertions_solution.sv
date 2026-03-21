// -------------------------------------------------------------------------
// Phase 0 Solution: SystemVerilog Assertions
// Topic: Immediate and Concurrent Assertions
// -------------------------------------------------------------------------

module sv_assertions_solution(
  input logic clk,
  input logic rst_n,
  input logic req,
  input logic gnt,
  input logic [3:0] mode
);

  // ---------------------------------------------------------
  // 1. Immediate Assertions
  // ---------------------------------------------------------
  always_comb begin
    // TODO 1: Write an immediate assertion to check that 'mode' is never 4'b1111.
    // Use $error("Invalid mode!") if it fails.
    if (rst_n) begin
      assert (mode != 4'b1111) else $error("Invalid mode!");
    end
  end

  // ---------------------------------------------------------
  // 2. Concurrent Assertions
  // ---------------------------------------------------------

  // TODO 2: Define a property 'p_gnt_follows_req'
  // Rule: If 'req' goes high, 'gnt' MUST go high on the next clock cycle.
  property p_gnt_follows_req;
    @(posedge clk) disable iff (!rst_n)
    req |=> gnt; // Non-overlapped implication (next cycle)
  endproperty

  // TODO 3: Assert the property 'p_gnt_follows_req'.
  // Use $error("Protocol error: Grant did not follow Request!") on failure.
  assert property(p_gnt_follows_req)
    else $error("Protocol error: Grant did not follow Request!");

  // TODO 4: Define and assert a property 'p_gnt_pulse_width'
  // Rule: Once 'gnt' goes high ($rose), it must stay high for exactly 2 cycles, then go low.
  property p_gnt_pulse_width;
    @(posedge clk) disable iff (!rst_n)
    $rose(gnt) |-> gnt ##1 (!gnt);
  endproperty

  assert property(p_gnt_pulse_width)
    else $error("Protocol error: Grant pulse width violation!");

  // TODO 5: Define and assert a property 'p_reset_behavior'
  // Rule: If 'rst_n' is 0, then 'req' and 'gnt' must be 0.
  // Note: This should be checked continuously.
  property p_reset_behavior;
    @(posedge clk)
    (!rst_n) |-> (!req && !gnt); // Overlapped implication (same cycle)
  endproperty

  assert property(p_reset_behavior)
    else $error("Reset error: Signals not cleared during reset!");

endmodule
