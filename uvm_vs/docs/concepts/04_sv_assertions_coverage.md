# Concept 4: SystemVerilog Assertions & Coverage

## SystemVerilog Assertions (SVA)

Assertions are used to verify design behavior and protocol timing. They continuously monitor signals and trigger errors if rules are violated.

### Immediate Assertions
Used in procedural blocks (like `always` or `initial`). They evaluate immediately like an `if` statement.

```systemverilog
always_ff @(posedge clk) begin
  if (req) begin
    assert(grant == 1) else $error("Grant not asserted on req");
  end
end
```

### Concurrent Assertions
Evaluated concurrently based on a clock. They describe behavior over time using temporal logic.

```systemverilog
// Property definition
property p_req_grant;
  @(posedge clk) req |=> ##[1:3] grant;
  // If req is high, next cycle (|=>) grant must be high within 1 to 3 cycles (##[1:3])
endproperty

// Assertion
assert property(p_req_grant)
  else $error("Protocol Violation: Grant did not arrive within 3 cycles of Req");
```

## Functional Coverage

Coverage measures *what* scenarios have been tested, ensuring all desired behaviors are exercised by the stimulus.

### Covergroups
Containers for defining what to measure.

```systemverilog
covergroup cg_axi_transfer @(posedge clk);
  // Coverpoint measures specific variables
  cp_burst_type: coverpoint req.burst {
    bins fixed = {2'b00};
    bins incr  = {2'b01};
    bins wrap  = {2'b10};
  }

  // Cross coverage measures combinations
  cross_burst_size: cross cp_burst_type, req.size;
endgroup

// Instantiation
cg_axi_transfer cg_inst = new();
```
