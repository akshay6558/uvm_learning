# Concept 8: SystemVerilog Assertions & Coverage

## Assertions
Assertions check that a design behaves correctly.

### Immediate Assertions
Executed like procedural statements. Useful in testbenches to verify software state.
```systemverilog
assert (addr < 32'hFFFF) else $error("Address out of bounds!");
```

### Concurrent Assertions
Evaluated over multiple clock cycles. Tied to a clock edge. Used mainly in RTL and monitors.
```systemverilog
property p_req_ack;
  @(posedge clk) req |=> ack; // If req, then ack on next cycle
endproperty
assert property (p_req_ack);
```

## Functional Coverage
Measures what features of the design have been tested by the testbench.

### Covergroups and Coverpoints
- **Covergroup:** A container for coverage metrics.
- **Coverpoint:** Specifies a specific variable to measure.
- **Bins:** Categories of values you want to see.

```systemverilog
covergroup cg_packet @(posedge clk);
  cp_addr: coverpoint req.addr {
    bins low  = {[0:127]};
    bins high = {[128:255]};
  }
  cp_op: coverpoint req.opcode;
  cross_op_addr: cross cp_op, cp_addr;
endgroup

cg_packet cg = new(); // Instantiate
```
