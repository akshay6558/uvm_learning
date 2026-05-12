# Checkpoint 08: Scoreboards

## Instructions
Answer the following questions to test your understanding of UVM Scoreboards.

### Question 1
Why does a scoreboard often need to declare custom analysis imps using `` `uvm_analysis_imp_decl ``?

**Your Answer:**
[Write your answer here]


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

**Your Answer:**
[Write your answer here]


### Question 3
What SystemVerilog data structure is most appropriate for storing expected transactions if the DUT might process and output transactions in a different order than they were received (Out-Of-Order processing)?

**Your Answer:**
[Write your answer here]
