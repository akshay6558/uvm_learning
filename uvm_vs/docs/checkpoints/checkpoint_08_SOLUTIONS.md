# Checkpoint 08: Functional Coverage - Solutions

---

### Question 1: Code vs Functional Coverage
What is the fundamental difference between Code Coverage and Functional Coverage? If you have 100% Code Coverage, does that mean your design is fully tested?

*Answer:*
**Code Coverage** measures how much of the source code (RTL) has been executed during simulation (lines, branches, conditions).
**Functional Coverage** measures how many of the specified *features* and scenarios from the test plan have been exercised.

Having 100% code coverage does *not* mean the design is fully tested. It only means every line of code was run at least once. It doesn't tell you if a line produced the correct result under a specific, rare combination of inputs (a functional scenario). A design could have 100% code coverage but still be missing critical feature tests.

### Question 2: The `uvm_subscriber` Component
When implementing functional coverage in UVM, what is the one mandatory function that a `uvm_subscriber` must implement?

*Answer:*
`write(T t)` (where `T` is the type of transaction you are receiving). This function is automatically called when the monitor broadcasts a transaction over its analysis port.

### Question 3: Coverage Constructs
Define the following SystemVerilog coverage constructs in your own words:

*Answer:*
- **covergroup:** A container for coverage definitions (coverpoints and crosses). It encapsulates a set of related coverage metrics.
- **coverpoint:** Defines a specific variable or expression (like `addr`, `len`, `write_enable`) whose values you want to track.
- **bins:** The specific values or ranges of values within a `coverpoint` that you want to count (e.g., bins for "address = 0", "address = max", or "address between 1 and 100").
- **cross:** Defines coverage for the combination of two or more coverpoints. It checks if the Cartesian product of the bins has been hit (e.g., "Did we see a Write transaction (cp1) that was also an Unaligned access (cp2)?").

### Question 4: Analyzing Coverage Code
Look at the following pseudo-code for a covergroup. What specific scenario is being checked by `cx_aligned_writes`?

```systemverilog
covergroup cg_axi;
  cp_type: coverpoint item.write_enable {
    bins write = {1};
    bins read  = {0};
  }

  cp_align: coverpoint item.addr[1:0] {
    bins aligned   = {2'b00};
    bins unaligned = {2'b01, 2'b10, 2'b11};
  }

  cx_aligned_writes: cross cp_type, cp_align {
    ignore_bins not_a_write = binsof(cp_type.read);
  }
endgroup
```

*Answer:*
The `cx_aligned_writes` cross is checking whether the simulation has seen both:
1.  **Aligned Write Transactions** (where `write_enable` is 1 AND `addr[1:0]` is `2'b00`).
2.  **Unaligned Write Transactions** (where `write_enable` is 1 AND `addr[1:0]` is not `2'b00`).

The `ignore_bins` clause explicitly excludes read transactions from this cross coverage calculation. So it only cares about the alignment of *writes*.

### Question 5: When to Sample Coverage
In a typical `uvm_subscriber`, when should you call the `.sample()` method on your covergroup?

*Answer:*
You should call `.sample()` inside the `write()` function, *after* assigning the incoming transaction data to the local variables that the covergroup is monitoring. This ensures coverage is sampled every time a new transaction arrives from the monitor.
