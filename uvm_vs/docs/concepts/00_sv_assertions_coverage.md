# Concept: Assertions and Coverage

## 1. SystemVerilog Assertions (SVA)
Assertions are used to verify the design's behavior over time. They are strictly bound to clock cycles.

### Types of Assertions
1. **Immediate Assertions:** Executed like procedural statements (inside `initial` or `always` blocks). No concept of time.
   ```systemverilog
   always_comb begin
     assert (a != b) else $error("a equals b!");
   end
   ```
2. **Concurrent Assertions:** Evaluated continuously based on a clock edge. Used for protocol checking.
   ```systemverilog
   property p_req_ack;
     @(posedge clk) req |=> ack; // If req is high, ack must be high next cycle
   endproperty

   assert property (p_req_ack);
   ```

### Operators
- `|->` (Overlapped Implication): The consequent starts on the *same* clock cycle.
- `|=>` (Non-overlapped Implication): The consequent starts on the *next* clock cycle.
- `[*n]` (Consecutive Repetition): Signal remains true for `n` consecutive cycles.
- `##n` (Delay): Wait `n` clock cycles.

## 2. Functional Coverage
Functional coverage measures *what* features of the design have been exercised by the testbench.

### Covergroups
A `covergroup` is a container for coverage metrics. It is sampled explicitly using the `.sample()` method or triggered by a clock edge.

```systemverilog
covergroup cg_axi_txn @(posedge clk);
  // Coverpoints
endgroup
```

### Coverpoints and Bins
A `coverpoint` defines a specific variable or expression to monitor.
`bins` categorize the values you want to track.

```systemverilog
covergroup cg_axi_addr;
  cp_addr: coverpoint addr {
    bins low_range  = {[0:255]};
    bins mid_range  = {[256:1023]};
    bins high_range = {[1024:$]};
  }
endgroup
```

### Cross Coverage
Measures the correlation between two or more coverpoints.
```systemverilog
covergroup cg_cross;
  cp_addr: coverpoint addr;
  cp_rw:   coverpoint rw;

  cross_addr_rw: cross cp_addr, cp_rw;
endgroup
```
