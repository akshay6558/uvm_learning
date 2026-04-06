# SystemVerilog Basics: Assertions & Coverage

## 1. Functional Coverage

Functional coverage measures *what* features of the design have been tested by your testbench, based on the design specification.

### Covergroups and Coverpoints

- **Covergroup:** A container for coverage metrics. Must be instantiated.
- **Coverpoint:** Specifies a specific variable or expression to sample.
- **Bins:** Categories within a coverpoint that track specific values or ranges.

```systemverilog
class Transaction;
  rand bit [1:0] mode;
  rand bit [3:0] addr;

  covergroup cg;
    // Coverpoint for mode
    cp_mode: coverpoint mode {
      bins read  = {0};
      bins write = {1};
      bins idle  = {2, 3};
    }

    // Coverpoint for address ranges
    cp_addr: coverpoint addr {
      bins low  = {[0:7]};
      bins high = {[8:15]};
    }

    // Cross coverage: did we test read/write in both low/high address spaces?
    cross_mode_addr: cross cp_mode, cp_addr;
  endgroup

  function new();
    cg = new(); // Instantiate covergroup
  endfunction

  function void sample();
    cg.sample(); // Trigger coverage collection
  endfunction
endclass
```

## 2. SystemVerilog Assertions (SVA)

Assertions are used to verify design intent by checking if specific conditions or sequences hold true during simulation.

### Immediate Assertions
Evaluated immediately when the statement is reached, like an `if` statement. Usually used in procedural blocks.

```systemverilog
always_comb begin
  // Check that grant is only asserted if request was asserted
  assert(req || !gnt) else $error("Grant without Request!");
end
```

### Concurrent Assertions
Evaluated continuously over time, synchronized to a clock. Used for checking temporal sequences (behavior over multiple clock cycles).

```systemverilog
// Property definition
property req_gnt_prop;
  @(posedge clk) req |=> ##[1:3] gnt;
  // If req is high, next cycle (|=>) wait 1 to 3 cycles (##[1:3]) for gnt to be high
endproperty

// Assertion statement
assert property (req_gnt_prop)
  else $error("Protocol Violation: gnt did not arrive 1-3 cycles after req");
```
