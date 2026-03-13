# Concept 4: Functional Coverage

## 1. What is Functional Coverage?
Functional coverage is a metric in verification that answers the question: "Have we tested everything we *intended* to test?" It ensures that the specific features, corner cases, and states of the design have been exercised by our stimulus.

## 2. Code Coverage vs Functional Coverage
- **Code Coverage:** Measures how many lines of RTL code were executed during simulation. It's automatically collected by the simulator but doesn't guarantee the design is functioning correctly, only that the code was run.
- **Functional Coverage:** Measures whether the specific combinations of signals and transactions defined by the test plan have been stimulated. It's written by the verification engineer.

## 3. How to Measure Functional Coverage
We use SystemVerilog `covergroup` and `coverpoint` constructs.

### Covergroups
A `covergroup` is a collection of coverage points. It defines a set of variables to track.
- A covergroup can be placed inside a UVM component like a subscriber or monitor.
- It must be explicitly sampled, typically using the `sample()` method.

### Coverpoints and Bins
A `coverpoint` targets a specific variable. It defines "bins", which are the possible values or ranges of values that the variable can take.

```systemverilog
covergroup cg;
  cp_rw: coverpoint write_enable {
    bins read = {0};
    bins write = {1};
  }
  cp_addr: coverpoint addr {
    bins low_addrs = {[0:100]};
    bins high_addrs = {[1000:2000]};
  }
endgroup
```

### Cross Coverage
A `cross` tracks the combination of two or more coverpoints. It ensures that specific combinations of states occurred.

```systemverilog
cross_rw_addr: cross cp_rw, cp_addr;
```
This ensures we not only tested reads and writes, and low and high addresses, but we tested *reads to low addresses*, *writes to low addresses*, *reads to high addresses*, and *writes to high addresses*.

## 4. Sampling Strategies
The most common place to sample coverage is in a `uvm_subscriber`. A subscriber receives transactions from a monitor via its analysis export, updating the covergroup when a transaction is written.

```systemverilog
class my_coverage extends uvm_subscriber#(my_seq_item);
  covergroup my_cg;
    // ... define coverpoints ...
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    my_cg = new();
  endfunction

  virtual function void write(my_seq_item t);
    // Update local variables if needed, then sample
    item_to_cover = t;
    my_cg.sample();
  endfunction
endclass
```

## Next Steps
Now apply this knowledge by completing `axi_coverage.sv` in the `phase3_components` directory!
