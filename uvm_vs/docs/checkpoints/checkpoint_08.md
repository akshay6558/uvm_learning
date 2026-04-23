# Checkpoint 8: Scoreboard Implementation

## Task 1: Theory Questions

### Question 1: What is the primary role of a scoreboard?
- Your answer:

### Question 2: Why are analysis port `write()` implementations functions instead of tasks?
- Your answer:

### Question 3: In an in-order pipeline, what data structure is most appropriate for a scoreboard?
- Your answer:

### Question 4: In a memory architecture where reads/writes can happen out-of-order to different addresses, what data structure is most appropriate?
- Your answer:

---

## Task 2: Code Analysis

Look at this faulty scoreboard implementation:

```systemverilog
`uvm_analysis_imp_decl(_mon)

class bad_scoreboard extends uvm_scoreboard;
  uvm_analysis_imp_mon #(axi_seq_item, bad_scoreboard) mon_export;
  bit [31:0] expected_data [$]; // Using a queue

  // ... build_phase ...

  virtual task write_mon(axi_seq_item item); // <--- Note: declared as task
    #10; // Wait a bit for signals to settle
    if (item.write_enable) begin
      expected_data.push_back(item.wdata);
    end else begin
      bit [31:0] exp = expected_data.pop_front();
      if (item.rdata != exp) `uvm_error("FAIL", "Mismatch!")
    end
  endtask
endclass
```

### Identify at least two bugs or bad practices in the above scoreboard logic:
1. Your answer:
2. Your answer:

---

## Task 3: Implementation

Complete the `axi_scoreboard.sv` file in the `phase3_scoreboards` directory by filling in all the `TODO` sections.

Once finished, review your code against `axi_scoreboard_SOLUTIONS.sv`.