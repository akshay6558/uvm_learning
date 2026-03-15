# Concept 6: Functional Coverage

## What is Functional Coverage?

Code coverage tells you what lines of RTL were executed. **Functional coverage** tells you what features of your test plan were exercised. It answers the question: "Did I generate all the conditions I care about?"

In UVM, coverage is often collected by a `uvm_subscriber` (a lightweight component with an `analysis_export` and a `write` function) that monitors the bus.

### Key Constructs: Covergroups, Coverpoints, and Bins

- **`covergroup`:** A container for coverage models. You instantiate a covergroup in your class.
- **`coverpoint`:** A specific variable you are tracking.
- **`bins`:** The specific values (or ranges of values) you care about for a coverpoint.

### Example: Tracking Read vs Write Operations

```systemverilog
covergroup my_cg;
  // Coverpoint tracking the write_enable signal
  cp_rw: coverpoint txn.write_enable {
    bins write_op = {1}; // Expected value for write
    bins read_op  = {0}; // Expected value for read
  }
endgroup
```

When this covergroup is sampled, if `write_enable` is 1, the `write_op` bin gets a "hit".

### Cross Coverage

Often, you don't just care if you did a read and did a write, you care if you did a read AND a write to the *same* address range. `cross` coverage checks combinations.

```systemverilog
covergroup my_cg;
  cp_rw: coverpoint txn.write_enable;
  cp_addr: coverpoint txn.addr {
    bins low = {[0:100]};
    bins high = {[101:200]};
  }

  // Did we read low, read high, write low, and write high?
  cross_rw_addr: cross cp_rw, cp_addr;
endgroup
```

## Sampling the Covergroup

A covergroup must be explicitly triggered (sampled). This is typically done in the `write()` function of a `uvm_subscriber` whenever a new transaction arrives.

```systemverilog
class my_coverage extends uvm_subscriber #(my_item);
  my_item m_item;

  covergroup my_cg;
    // Coverpoints based on m_item
  endgroup

  function new(string name="my_coverage", uvm_component parent=null);
    super.new(name, parent);
    my_cg = new(); // Instantiate covergroup
  endfunction

  virtual function void write(my_item t);
    m_item = t;    // Assign to local variable
    my_cg.sample(); // Explicitly sample
  endfunction
endclass
```
