# SystemVerilog Assertions (SVA) and Coverage

Verification is not just about driving stimulus; it's about proving the design works (Assertions) and proving you tested everything (Coverage).

## 1. SystemVerilog Assertions (SVA)

Assertions check design intent. They are the "watchdogs" of your simulation.

### Immediate Assertions
Checked instantly like an `if` statement. Usually placed in procedural blocks.

```systemverilog
always_ff @(posedge clk) begin
  if (req == 1) begin
    assert (grant == 1) else $error("Grant not given when requested!");
  end
end
```

### Concurrent Assertions
Evaluated continuously over time, synced to a clock. Used for complex temporal relationships.

```systemverilog
// "If valid goes high, ready must go high within 1 to 3 clock cycles"
property valid_ready_handshake;
  @(posedge clk) valid |-> ##[1:3] ready;
endproperty

assert property(valid_ready_handshake)
  else $error("Protocol Violation: Ready did not assert in time.");
```

*   `|->` (Overlapping Implication): Check consequence on the *same* clock cycle.
*   `|=>` (Non-overlapping Implication): Check consequence on the *next* clock cycle.
*   `##N` (Cycle Delay): Wait N clock cycles.

## 2. Functional Coverage

Code coverage (line, toggle, branch) is measured automatically by the simulator. **Functional coverage** is defined by the verification engineer to ensure specific features were tested.

### Covergroups and Coverpoints

*   **Covergroup:** A container for coverage metrics.
*   **Coverpoint:** A specific variable or expression to track.
*   **Bins:** Values or ranges to track within a coverpoint.

```systemverilog
class axi_coverage;
  logic [31:0] addr;
  logic [1:0]  burst_type;

  covergroup cg_axi @(posedge clk);
    // Track if we hit low, mid, and high addresses
    cp_addr: coverpoint addr {
      bins low_range  = {[0:1023]};
      bins mid_range  = {[1024:8191]};
      bins high_range = {[8192:$]};
    }

    // Track burst types
    cp_burst: coverpoint burst_type {
      bins fixed = {2'b00};
      bins incr  = {2'b01};
      bins wrap  = {2'b10};
    }

    // Cross coverage: track combinations (e.g., fixed burst in high range)
    cross_addr_burst: cross cp_addr, cp_burst;
  endgroup

  function new();
    cg_axi = new();
  endfunction
endclass
```
