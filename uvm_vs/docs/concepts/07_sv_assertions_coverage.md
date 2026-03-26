# Concept 4: SystemVerilog Assertions & Coverage

## 🔍 SystemVerilog Assertions (SVA)

Verifying hardware mathematically and temporally is critical. SVA provides a way to define properties that *must always hold true* over time.

### 1. Immediate Assertions

These act like standard `if` statements but trigger verification-specific failures. They execute sequentially with code.

```systemverilog
always_comb begin
  if (enable) begin
    assert(data != 0) else $error("Data cannot be zero when enabled!");
  end
end
```

### 2. Concurrent Assertions

These are temporal (clock-based) properties. They define a sequence of events across multiple cycles. They are the backbone of protocol checkers (like an AXI monitor).

**Structure:**
1. **Property:** The rules (e.g., "if REQ, then ACK within 3 cycles").
2. **Assertion:** Binding the property to a module/interface.

```systemverilog
property p_req_ack;
  @(posedge clk) req |-> ##[1:3] ack;
  // "If req is high, ack must go high within 1 to 3 clock cycles."
endproperty

assert property(p_req_ack) else $error("ACK timeout!");
```

### 3. SVA Operators

- `|->` (Overlapping Implication): "If A happens, check B on the *same* cycle."
- `|=>` (Non-overlapping Implication): "If A happens, check B on the *next* cycle."
- `##n` (Clock Delay): "Wait `n` clock cycles."
- `[*n]` (Consecutive Repetition): "A happens for `n` consecutive cycles."

## 📊 Functional Coverage

Coverage measures "Are we done testing?" It tracks which values, transitions, and scenarios have been hit during simulation.

### 1. Covergroups and Coverpoints

- **Covergroup:** A container for coverage metrics. Must be instantiated and sampled (like a class).
- **Coverpoint:** The specific variable or expression being tracked.
- **Bins:** The specific values or ranges we care about.

```systemverilog
covergroup cg_axi_addr @(posedge clk);
  cp_addr: coverpoint req.addr {
    bins lower_half = {[0:32'h7FFF_FFFF]};
    bins upper_half = {[32'h8000_0000:32'hFFFF_FFFF]};
  }
endgroup

// Instantiation & Sampling
cg_axi_addr cg = new(); // Create the covergroup object
```

### 2. Cross Coverage

Cross coverage tracks the intersection of two or more coverpoints. (e.g., "Did we test read transactions to the upper half of memory?")

```systemverilog
covergroup cg_axi_tx @(posedge clk);
  cp_cmd: coverpoint req.write_enable;
  cp_addr: coverpoint req.addr;

  cross_cmd_addr: cross cp_cmd, cp_addr;
  // Ensures reads to all addresses and writes to all addresses
endgroup
```

## 📝 UVM Integration

1. **Assertions (SVA):** Placed in the `uvm_monitor` or directly in the SystemVerilog `interface` to catch protocol violations.
2. **Coverage (Functional):** Placed in a `uvm_subscriber` (or monitor) to track sampled transactions and measure testbench completeness against the Verification Plan (vPlan).
