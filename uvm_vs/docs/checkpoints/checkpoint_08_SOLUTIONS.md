# Checkpoint 08: Scoreboards - SOLUTIONS

### Question 1
Why does a scoreboard often need to declare custom analysis imps using `` `uvm_analysis_imp_decl ``?

**Answer:**
A standard `uvm_analysis_imp` requires the receiving class to implement a function named exactly `write()`. Because a scoreboard usually connects to at least two different monitors (input and output), it needs two different ports. If it used two standard `uvm_analysis_imp` ports, both would require a function named `write()`, causing a name collision in SystemVerilog. The macro allows creating custom port types that map to uniquely named functions (like `write_expected` and `write_actual`).

### Question 2
Consider the following scoreboard code snippet. There is a critical architectural flaw in how it handles expected vs actual data. Identify the issue.

```systemverilog
virtual function void write_expected(my_txn t);
  expected_txn = t; // Store in a single variable
endfunction

virtual function void write_actual(my_txn t);
  if (expected_txn.data != t.data) begin
    `uvm_error("SCBD", "Mismatch!")
  end
endfunction
```

**Answer:**
The flaw is using a single variable (`expected_txn`) to store expected transactions instead of a Queue or FIFO. If the DUT is pipelined or slow, multiple expected transactions might arrive before the first actual transaction. A single variable will overwrite previous data, causing lost expectations and false mismatches. A queue (e.g., `expected_q[$]`) should be used.

### Question 3
What SystemVerilog data structure is most appropriate for storing expected transactions if the DUT might process and output transactions in a different order than they were received (Out-Of-Order processing)?

**Answer:**
An **Associative Array**. A queue requires strict FIFO ordering. An associative array allows storing expected transactions indexed by a unique identifier (like an ID tag or an Address), so they can be retrieved and compared regardless of the order they arrive from the DUT.
