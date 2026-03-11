# Concept 6: Functional Coverage Basics

## What is Functional Coverage?

Functional coverage measures **what functionality** of the design has been exercised by the testbench. It helps you determine when you have done enough verification.

### Key Points:
1. Defined using SystemVerilog `covergroup`.
2. Measures specific values, transitions, and conditions (e.g., Did we test all AXI burst lengths? Did we test all response types?).
3. Different from Code Coverage (which measures executed lines of code).
4. The goal is to reach 100% functional coverage based on a verification plan.

## The `uvm_subscriber`

The `uvm_subscriber` is a base class designed for coverage collection and checking.
- It extends `uvm_component`.
- It comes with a built-in `uvm_analysis_imp` named `analysis_export`.
- It requires you to implement a `write()` function to process the incoming transaction.

### Example of `uvm_subscriber`:

```systemverilog
class my_coverage extends uvm_subscriber #(my_trans);
  `uvm_component_utils(my_coverage)

  // The transaction to sample
  my_trans current_trans;

  // Define covergroup here...
  covergroup cg_example;
     // ...
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    cg_example = new(); // Instantiate covergroup
  endfunction

  // This write function is called automatically when the connected
  // monitor broadcasts a transaction
  function void write(my_trans t);
    current_trans = t;
    cg_example.sample(); // Sample the covergroup
  endfunction
endclass
```

## SystemVerilog `covergroup`

A `covergroup` encapsulates coverage models.

### `coverpoint`
A `coverpoint` defines a specific variable to measure.

```systemverilog
covergroup my_cg;
  // Measure values of an 8-bit variable
  cp_data: coverpoint data;
endgroup
```

### `bins`
A `bin` is a container for specific values or ranges of a `coverpoint`.
- You can specify exact values.
- You can specify ranges `[min:max]`.
- You can specify transitions `val1 => val2`.

```systemverilog
covergroup my_cg;
  cp_burst_len: coverpoint burst_len {
    bins single_beat = {0};
    bins small_burst = {[1:3]};
    bins max_burst   = {15}; // Assuming 4-bit ARLEN
  }
endgroup
```

### `cross`
A `cross` measures combinations of multiple coverpoints.

```systemverilog
covergroup my_cg;
  cp_type: coverpoint trans_type { bins read={READ}; bins write={WRITE}; }
  cp_resp: coverpoint response { bins ok={OKAY}; bins err={ERROR}; }

  // Cross coverage: Measure read OK, read ERR, write OK, write ERR
  cr_type_resp: cross cp_type, cp_resp;
endgroup
```

## When and How to Sample
1. The `write()` method is called asynchronously by the monitor whenever a transaction completes.
2. Store the transaction in a class variable (`current_trans = t`).
3. Call `.sample()` on your `covergroup`.

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
