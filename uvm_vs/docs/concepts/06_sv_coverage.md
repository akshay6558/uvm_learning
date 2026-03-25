# Functional Coverage in SystemVerilog

Functional coverage measures *what* features of your design have been tested by the stimuli you generated. It differs from code coverage (which measures which lines of RTL code were executed) by checking if specific values, transitions, or combinations occurred.

In UVM, you typically implement covergroups inside Monitors or a dedicated Coverage Collector component.

## 1. Covergroups, Coverpoints, and Bins

-   **Covergroup:** The container for coverage models. You must instantiate a covergroup and call its `sample()` method to record data.
-   **Coverpoint:** A specific variable or expression you want to measure coverage for.
-   **Bin:** A set of values within a coverpoint. When a sampled value falls into a bin, that bin is marked as "covered."

```systemverilog
class InstructionCoverage;
  logic [3:0] opcode;
  logic [7:0] address;

  // Define the Covergroup
  covergroup cg_inst @(posedge clk);

    // Coverpoint for opcode
    cp_opcode: coverpoint opcode {
      // Explicit bins
      bins add = {4'h1};
      bins sub = {4'h2};
      bins others = default; // Catches everything else
    }

    // Coverpoint for address (implicit bins)
    cp_addr: coverpoint address {
      // Create 4 bins automatically covering the range 0-255
      option.auto_bin_max = 4;
    }
  endgroup

  function new();
    cg_inst = new(); // Instantiate covergroup
  endfunction

  // Method to call from monitor/testbench
  function void sample_data(logic [3:0] op, logic [7:0] addr);
    this.opcode = op;
    this.address = addr;
    cg_inst.sample(); // Record coverage based on current values
  endfunction
endclass
```

## 2. Bin Types

You can explicitly control what values to track or ignore:

1.  **State Bins (`bins`):** Track specific values or ranges.
    `bins low_range = {[0:15]};`
2.  **Transition Bins (`=>`):** Track a sequence of values over time.
    `bins add_then_sub = (4'h1 => 4'h2);`
3.  **Ignore Bins (`ignore_bins`):** Values you don't care about testing. They are removed from coverage calculation.
    `ignore_bins reserved = {4'hF};`
4.  **Illegal Bins (`illegal_bins`):** Values that should *never* happen. If sampled, simulation throws an error.
    `illegal_bins invalid_op = {4'h0};`

## 3. Cross Coverage

Cross coverage tracks the *combination* of two or more coverpoints. It ensures you've tested all required interactions between different variables.

```systemverilog
class TransactionCoverage;
  logic write_enable;
  logic [3:0] address_type;

  covergroup cg_trans @(posedge clk);
    cp_we: coverpoint write_enable;

    cp_addr_type: coverpoint address_type {
      bins memory = {4'h1};
      bins io = {4'h2};
    }

    // Cross Coverage
    // Creates bins for: (we=0, mem), (we=1, mem), (we=0, io), (we=1, io)
    cross_we_addr: cross cp_we, cp_addr_type;
  endgroup

  function new(); cg_trans = new(); endfunction
endclass
```
