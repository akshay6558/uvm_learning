# Concept 0: SystemVerilog Functional Coverage

Functional coverage answers the question: **"Did we test all the features we meant to test?"**
It differs from code coverage, which only tracks which lines of RTL were executed.

## Key Components

1.  **Covergroup**: The container for coverage definitions. Can be instantiated multiple times.
2.  **Coverpoint**: Defines a specific variable or expression to track.
3.  **Bins**: Bins define the specific values or ranges we care about within a coverpoint. By default, tools auto-generate bins, but explicit bins are safer.
4.  **Cross**: Tracks the combination of two or more coverpoints.

## Example Syntax

```systemverilog
class axi_item;
  rand bit [1:0] burst_type; // 0=FIXED, 1=INCR, 2=WRAP
  rand bit [3:0] burst_len;

  covergroup cg_axi;
    // Track which burst types were generated
    cp_burst: coverpoint burst_type {
      bins fixed = {0};
      bins incr  = {1};
      bins wrap  = {2};
      illegal_bins rsvd = {3};
    }

    // Track lengths
    cp_len: coverpoint burst_len {
      bins single = {0};
      bins short  = {[1:7]};
      bins long   = {[8:15]};
    }

    // Track the combination (e.g. did we see a WRAP with a long burst?)
    x_burst_len: cross cp_burst, cp_len;
  endgroup

  function new();
    cg_axi = new(); // Instantiate covergroup
  endfunction

  function void post_randomize();
    cg_axi.sample(); // Sample coverage after randomization
  endfunction
endclass
```