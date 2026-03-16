# Concept 3: Coverage Basics

## What is Functional Coverage?

Functional coverage measures **what aspects of the design functionality have been exercised** during simulation.

### Key Points:
1. Defined by the verification engineer (unlike Code Coverage).
2. Measures progress against the verification plan.
3. Implemented using SystemVerilog `covergroup`s and `coverpoint`s.
4. In UVM, typically implemented inside a `uvm_subscriber`.

## UVM Subscriber

A `uvm_subscriber` is a **component designed specifically to receive and process transactions** from an analysis port. It is an extension of `uvm_component` that already includes an `uvm_analysis_export` and a pure virtual `write` function.

### Key Characteristics:
1. Extends `uvm_subscriber#(TRANSACTION_TYPE)`.
2. Has a built-in `uvm_analysis_export`.
3. Requires you to implement `write(TRANSACTION_TYPE t)`.

```systemverilog
class my_coverage extends uvm_subscriber #(my_item);
  `uvm_component_utils(my_coverage)

  // SystemVerilog covergroup
  covergroup cg;
    // ...
  endgroup

  // Constructor and initialization
  function new(string name, uvm_component parent);
    super.new(name, parent);
    cg = new();
  endfunction

  // Implementation of write
  function void write(my_item t);
    // 1. Store transaction
    this.item = t;
    // 2. Sample covergroup
    cg.sample();
  endfunction
endclass
```

## Covergroups and Coverpoints

A `covergroup` contains `coverpoint`s, which specify the variables or expressions to measure.

```systemverilog
covergroup axi_cg;
  // A simple coverpoint: Did we see all possible values of write_enable?
  cp_we: coverpoint item.write_enable;

  // A coverpoint with explicit bins:
  cp_addr: coverpoint item.addr {
    // 3 explicit bins
    bins low_range  = {[0:255]};
    bins mid_range  = {[256:1023]};
    bins high_range = {[1024:$]};
  }

  // A cross coverpoint: Did we test all ranges for BOTH read and write?
  cross_we_addr: cross cp_we, cp_addr;
endgroup
```

## Bins

Bins define the **categories of values** you want to track for a coverpoint.

1. **Implicit Bins:** Automatically created for every possible value.
   `coverpoint bit_var;` (Creates two bins: 0 and 1)
2. **Explicit Bins:** Manually defined ranges or specific values.
   `bins my_bin = {1, 2, [5:10]};`
3. **Illegal Bins:** Values that should never happen (will flag an error).
   `illegal_bins error_state = {4'b1111};`
4. **Ignore Bins:** Values that are possible but you don't care about measuring.
   `ignore_bins unused = {0, 100};`

## Sampling

Coverage doesn't happen automatically; you must explicitly call `.sample()` on the covergroup when valid data is present. In UVM, this is usually done inside the `write()` function of a subscriber.

## Goals

You can set a coverage goal (e.g., 100%) for a covergroup. Simulation runs until the cumulative functional coverage across all covergroups reaches an acceptable target, closing the verification loop.
