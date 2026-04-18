# SystemVerilog Assertions & Coverage

## Assertions

Used to verify that design behavior matches the specification.

**1. Immediate Assertions:** Execute like procedural statements. Checked instantly.
```systemverilog
always_comb begin
  assert(a && b) else $error("A and B must be true");
end
```

**2. Concurrent Assertions:** Span over time (clock cycles). Evaluated continuously.
```systemverilog
property p_req_ack;
  @(posedge clk) req |=> ##[1:3] ack; // If req, ack must happen within 1-3 cycles
endproperty
assert property (p_req_ack);
```

## Functional Coverage

Measures *what* features of the design have been exercised by the testbench.

```systemverilog
covergroup cg_axi @(posedge clk);
  cp_addr: coverpoint req.addr {
    bins low  = {[0:31]};
    bins high = {[32:63]};
  }
  cp_type: coverpoint req.write_enable;
  cross_addr_type: cross cp_addr, cp_type;
endgroup

cg_axi cg = new();
```
