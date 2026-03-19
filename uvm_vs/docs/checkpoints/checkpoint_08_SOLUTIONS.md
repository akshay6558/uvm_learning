# Checkpoint 8 Solutions: Coverage Concepts

## Task 1: Understanding Functional Coverage

### Question 1: What is the primary purpose of functional coverage?
**Answer:** The primary purpose is to ensure that all critical functions, features, and corner cases specified in the verification plan have been exercised by the test suite. It tells you "what" you tested, not just "how much" code executed.

### Question 2: How is functional coverage different from code coverage?
**Answer:** Code coverage is automatically extracted by the simulator to show which lines of code, branches, or conditions in the RTL were executed. Functional coverage is user-defined (using covergroups/coverpoints) to measure whether specific meaningful design scenarios or combinations of events occurred.

---

## Task 2: Implement Coverage Collection

```systemverilog
class axi_coverage extends uvm_subscriber #(axi_seq_item);
  `uvm_component_utils(axi_coverage)

  axi_seq_item req;

  // ✅ SOLUTION: Define covergroup
  covergroup axi_cg;
    option.per_instance = 1;

    cp_addr: coverpoint req.addr {
      bins low_range  = {[0:32'h0FFF]};
      bins mid_range  = {[32'h1000:32'h7FFF]};
      bins high_range = {[32'h8000:32'hFFFF]};
    }

    cp_we: coverpoint req.write_enable {
      bins read  = {0};
      bins write = {1};
    }

    cr_addr_we: cross cp_addr, cp_we;
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // ✅ SOLUTION: Instantiate the covergroup
    axi_cg = new();
  endfunction

  virtual function void write(axi_seq_item t);
    // ✅ SOLUTION: Copy transaction and sample
    req = t;
    axi_cg.sample();
  endfunction
endclass
```

---

## Task 3: Coverage Definition Questions

### 1. **What is a `coverpoint`?**
**Answer:** A coverpoint specifies a target variable or expression to sample. It tracks the distribution of values that the variable takes during simulation.

### 2. **What does a `cross` coverage point measure?**
**Answer:** A cross point measures the simultaneous occurrence of values defined in two or more coverpoints. It ensures that combinations of scenarios happen (e.g., verifying read operations specifically in the high address range).

### 3. **If a bin specifies `bins my_bin = { [10:20] };`, when is this bin hit?**
**Answer:** The bin is hit if the sampled variable's value falls anywhere between 10 and 20 (inclusive) when the `sample()` function is called.

---

## Task 4: Advanced Coverage Definitions

```systemverilog
// Inside covergroup axi_cg:
  coverpoint req.burst_len {
    // ✅ SOLUTION:
    bins single = {1};
    bins short  = {[2:4]};
    bins medium = {[5:8]};
    bins long   = {[9:16]};
  }
```

---

## Integration Questions:

### 1. **How does a `uvm_subscriber` receive transactions?**
**Answer:** It provides a built-in `uvm_analysis_imp` (an analysis export implementation) called `analysis_export`. A monitor connects its `analysis_port` to this export. When the monitor calls `write()`, it executes the `write()` function defined inside the subscriber.

### 2. **When defining a covergroup, what does `option.per_instance = 1;` do?**
**Answer:** By default, coverage is tracked globally per covergroup type. `option.per_instance = 1` tells the tool to keep separate coverage statistics for each individual instance of that covergroup. This is useful if you have multiple coverage collectors (e.g., one per agent) and want to view their coverage separately.