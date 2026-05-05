# Concept 5: Assertions and Coverage

## 1. SystemVerilog Assertions (SVA)
Assertions are used to verify design intent and check for protocol violations. They are a core component of Assertion-Based Verification (ABV).

### Immediate Assertions
Executed sequentially like standard procedural code. Usually placed inside `always` blocks or tasks.

```systemverilog
always_comb begin
  if (req && !grant)
    assert (state == WAIT) else $error("Protocol violation: Not in WAIT state");
end
```

### Concurrent Assertions
Evaluated continuously based on clock cycles. They observe variables over time, making them ideal for temporal checks (e.g., "if A happens, B must happen within 3 cycles").

```systemverilog
// Property definition
property grant_after_req;
  @(posedge clk) req |=> ##[1:3] grant;
endproperty

// Assertion
assert property (grant_after_req)
  else $error("Grant did not arrive within 3 cycles of Req");
```

## 2. Functional Coverage
Coverage measures *what* has been tested. Functional coverage defines specific scenarios or combinations of values that the testbench must hit to achieve confidence in verification.

### Covergroups
A `covergroup` defines what needs to be measured. It contains `coverpoints` (specific variables to track) and `crosses` (combinations of coverpoints).

```systemverilog
class Transaction;
  rand bit [1:0] cmd; // 0=NOP, 1=READ, 2=WRITE
  rand bit [3:0] addr;

  // Covergroup definition
  covergroup cg_trans;
    cp_cmd: coverpoint cmd {
      bins read  = {1};
      bins write = {2};
    }
    cp_addr: coverpoint addr {
      bins low  = {[0:7]};
      bins high = {[8:15]};
    }
    // Cross coverage: Ensure we see READs/WRITEs to both low/high addresses
    cross_cmd_addr: cross cp_cmd, cp_addr;
  endgroup

  function new();
    cg_trans = new(); // Instantiate covergroup
  endfunction

  function void post_randomize();
    cg_trans.sample(); // Sample data after randomization
  endfunction
endclass
```
