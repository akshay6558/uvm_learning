# Concept 05: SystemVerilog Assertions & Coverage

Assertions and Coverage are the pillars of metric-driven verification. Assertions check *correctness* (did it work right?), while coverage checks *completeness* (did we test everything?).

## 1. Assertions
Assertions continuously monitor the DUT signals to detect protocol violations or design bugs.

### Immediate Assertions
Execute like standard procedural code inside `always` or `initial` blocks.

```systemverilog
always_comb begin
  if (req && !grant) begin
    assert(timeout_counter < MAX) else $error("Timeout occurred!");
  end
end
```

### Concurrent Assertions
Evaluated continuously based on a clock. Uses sequences and properties. Usually placed outside procedural blocks.

```systemverilog
// Property: If req goes high, grant must go high 1 to 3 cycles later
property req_ack_prop;
  @(posedge clk) disable iff (rst)
  req |-> ##[1:3] grant;
endproperty

// Assertion statement
assert property (req_ack_prop) else $error("Protocol violation: Req without Ack");
```

## 2. Functional Coverage
Measures which features or scenarios have been exercised during the simulation.

### Covergroups
A `covergroup` defines what needs to be measured. It contains `coverpoints` (specific variables) and `cross` coverage (combinations of variables).

```systemverilog
covergroup mem_cg @(posedge clk);
  // Cover a specific variable
  cp_addr: coverpoint addr {
    bins low  = {[0:255]};
    bins mid  = {[256:511]};
    bins high = {[512:1023]};
  }

  cp_rw: coverpoint rw_en {
    bins read  = {0};
    bins write = {1};
  }

  // Cross coverage: did we read AND write to ALL memory regions?
  cross_addr_rw: cross cp_addr, cp_rw;
endgroup

// Instantiation and sampling
mem_cg cg_inst = new(); // Must be instantiated
// cg_inst.sample() is called automatically because of @(posedge clk)
```
