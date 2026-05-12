# Concept 0: SystemVerilog Assertions and Coverage

Verification is about two things: checking correctness (Assertions) and measuring progress (Coverage).

## SystemVerilog Assertions (SVA)
SVA allows you to specify complex temporal (time-based) behaviors concisely.

### Concurrent Assertions
- Evaluated continuously in the background, triggered by a clock.
- Excellent for protocol checking (e.g., AXI handshakes).

```systemverilog
property p_req_ack;
  @(posedge clk) req |-> ##[1:3] ack;
endproperty
assert_req_ack: assert property(p_req_ack)
  else $error("Ack did not arrive in time!");
```
- `|->` (Overlapping Implication): If LHS is true, check RHS on the *same* clock cycle.
- `|=>` (Non-overlapping Implication): If LHS is true, check RHS on the *next* clock cycle.
- `##N`: Delay of N clock cycles.

## Functional Coverage
While code coverage checks if every line of code executed, functional coverage checks if the design was tested according to the verification plan.

### Covergroups
- Defined using the `covergroup` block.
- Contains `coverpoint`s, which specify variables or expressions to monitor.
- Contains `bins`, which define specific values or ranges to track.

```systemverilog
covergroup cg_axi_burst @(posedge clk);
  cp_burst_type: coverpoint awburst {
    bins fixed = {2'b00};
    bins incr  = {2'b01};
    bins wrap  = {2'b10};
  }
endgroup
```
By analyzing coverage reports, you know exactly which scenarios your testbench hasn't generated yet!
