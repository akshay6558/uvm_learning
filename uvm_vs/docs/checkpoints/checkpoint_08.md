# Checkpoint 08: Functional Coverage

**Instructions:** Answer the following questions based on your understanding of UVM coverage and the `06_coverage_basics.md` concept guide. Once finished, compare your answers with `checkpoint_08_SOLUTIONS.md`.

---

### Question 1: Code vs Functional Coverage
What is the fundamental difference between Code Coverage and Functional Coverage? If you have 100% Code Coverage, does that mean your design is fully tested?

*Your Answer:*
```text
[Type your answer here]
```

### Question 2: The `uvm_subscriber` Component
When implementing functional coverage in UVM, we typically extend the `uvm_subscriber` class. What is the one mandatory function that a `uvm_subscriber` must implement to receive data?

*Your Answer:*
```text
[Type your answer here]
```

### Question 3: Coverage Constructs
Define the following SystemVerilog coverage constructs in your own words:
- `covergroup`:
- `coverpoint`:
- `bins`:
- `cross`:

*Your Answer:*
```text
[Type your answer here]
```

### Question 4: Analyzing Coverage Code
Look at the following pseudo-code for a covergroup. What specific scenario is being checked by `cx_aligned_writes`? Be specific about the transaction properties.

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

*Your Answer:*
```text
[Type your answer here]
```

### Question 5: When to Sample Coverage
In a typical `uvm_subscriber`, when should you call the `.sample()` method on your covergroup?

*Your Answer:*
```text
[Type your answer here]
```
