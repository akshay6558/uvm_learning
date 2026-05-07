# Checkpoint 7: Scoreboards and TLM Communication

## Task 1: Understanding TLM Basics

### Question 1: What is the main difference between an analysis port and an analysis export?
- Your answer:

### Question 2: Why do we use `uvm_tlm_analysis_fifo` in a scoreboard instead of connecting the monitor directly to the scoreboard's run phase?
- Your answer:

### Question 3: How many components can listen to a single `uvm_analysis_port` broadcast? What happens if zero components are listening?
- Your answer:

---

## Task 2: Associative Arrays for Memory Models

### Question 4: In SystemVerilog, what is an associative array, and why is it preferred over a fixed-size array for modeling a full 32-bit address space in a scoreboard?
- Your answer:

### Question 5: How do you check if a specific key (address) exists in an associative array?
- Your answer:

---

## Task 3: Scoreboard Implementation Concepts

### Question 6: A typical AXI Scoreboard receives both write transactions and read transactions. Describe the logical flow of how a scoreboard should handle a WRITE transaction vs. a READ transaction.
- Your answer:

### Question 7: You are writing the `run_phase` comparison loop. Fill in the missing `get` calls and condition for a mismatch.

```systemverilog
task run_phase(uvm_phase phase);
  axi_seq_item expected_txn;
  axi_seq_item actual_txn;

  forever begin
    // 1. Get transactions from the FIFOs
    // YOUR CODE HERE:

    // YOUR CODE HERE:

    // 2. Compare the actual transaction data with the expected transaction data
    // YOUR CODE HERE:
    if (                               ) begin
      `uvm_error("SCB_FAIL", $sformatf("Mismatch! Expected data: %0h, Actual data: %0h", expected_txn.data, actual_txn.data))
    end else begin
      `uvm_info("SCB_PASS", "Data matches correctly!", UVM_LOW)
    end
  end
endtask
```

---

## Challenge Question

### Scenario:
A read transaction arrives at the scoreboard, but the associative array doesn't have an entry for that address (i.e., it was never written to by the testbench before).

How should the scoreboard handle this situation? Should it throw an error, ignore it, or assume a default value (like `0x00000000` or `0xXXXXXXXX`)? Why?
- Your answer:
