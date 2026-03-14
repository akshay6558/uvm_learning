# Concept 03: Functional Coverage in UVM

## What is Functional Coverage?

Functional coverage measures **what functionality of the design has been exercised** by the tests. Unlike code coverage (which checks if lines of code were executed), functional coverage is defined by the verification engineer based on the test plan and verification requirements.

### Key Points:
1. It is user-defined using **covergroups**, **coverpoints**, and **crosses**.
2. It answers the question: "Have we hit all interesting scenarios, corner cases, and protocol states?"
3. A UVM coverage collector component extends `uvm_subscriber` or `uvm_component` to receive transactions via an analysis port and sample coverage.

## Covergroups and Coverpoints

A `covergroup` specifies a set of variables to sample.
A `coverpoint` defines specific values, ranges, or transitions to observe for a particular variable.

```systemverilog
covergroup cg_axi_transaction;
  // Sample read/write operations
  cp_op_type: coverpoint tx.write_enable {
    bins write_op = {1};
    bins read_op  = {0};
  }

  // Sample response types
  cp_resp: coverpoint tx.bresp {
    bins okay   = {0}; // OKAY
    bins exokay = {1}; // EXOKAY
    bins slverr = {2}; // SLVERR
    bins decerr = {3}; // DECERR
  }

  // Cross coverage: See which responses happened for reads and writes
  cross_op_resp: cross cp_op_type, cp_resp;
endgroup
```

## How Coverage is Collected in UVM

1. **UVM Subscriber**: UVM provides `uvm_subscriber#(TYPE)`, which has a built-in `uvm_analysis_imp` and requires the user to implement the `write(TYPE t)` function. This makes it perfect for coverage collectors!
2. **Sampling**: You trigger the coverage collection in the `write()` function by calling the `sample()` method on your covergroup instances.

### Example UVM Coverage Collector:

```systemverilog
class my_coverage_collector extends uvm_subscriber #(my_transaction);
  `uvm_component_utils(my_coverage_collector)

  // Declare covergroup
  covergroup my_cg;
    // ... define coverpoints ...
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // Instantiate covergroup
    my_cg = new();
  endfunction

  // The write function required by uvm_subscriber
  virtual function void write(my_transaction t);
    // Update local transaction handles or signals
    // Call the sample method on the covergroup
    my_cg.sample();
  endfunction
endclass
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
