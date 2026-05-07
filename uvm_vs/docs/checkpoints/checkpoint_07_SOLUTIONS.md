# Checkpoint 7: Scoreboards and TLM Communication - SOLUTIONS

## Task 1: Understanding TLM Basics

### Question 1: What is the main difference between an analysis port and an analysis export?
- **Answer:** An analysis port (`uvm_analysis_port`) is used to broadcast transactions out of a component (e.g., a monitor). An analysis export (`uvm_analysis_export`) is used to receive those transactions into a component (e.g., a scoreboard or coverage collector). Port = Sender, Export = Receiver.

### Question 2: Why do we use `uvm_tlm_analysis_fifo` in a scoreboard instead of connecting the monitor directly to the scoreboard's run phase?
- **Answer:** The monitor's `write()` function is non-blocking and executes immediately. The scoreboard's `run_phase` often needs to block while waiting for transactions to arrive, or it might take time to process them. The FIFO acts as a buffer. The monitor writes immediately into the FIFO, and the scoreboard consumes from the FIFO at its own pace using blocking `.get()` calls.

### Question 3: How many components can listen to a single `uvm_analysis_port` broadcast? What happens if zero components are listening?
- **Answer:** Zero, one, or many components can listen to a single analysis port. If zero components are connected, the transaction is safely dropped without causing any errors. This makes analysis ports perfect for passive observation.

---

## Task 2: Associative Arrays for Memory Models

### Question 4: In SystemVerilog, what is an associative array, and why is it preferred over a fixed-size array for modeling a full 32-bit address space in a scoreboard?
- **Answer:** An associative array is a sparse array that dynamically allocates memory only when an element is written to it (similar to a hash map/dictionary). A fixed 32-bit array would require `2^32` elements, consuming way too much host memory. An associative array only consumes memory for the specific addresses actually accessed during the simulation.

### Question 5: How do you check if a specific key (address) exists in an associative array?
- **Answer:** You use the `.exists(key)` method. Example: `if (ref_memory.exists(addr)) ...`

---

## Task 3: Scoreboard Implementation Concepts

### Question 6: A typical AXI Scoreboard receives both write transactions and read transactions. Describe the logical flow of how a scoreboard should handle a WRITE transaction vs. a READ transaction.
- **Answer:**
  - **Write Transaction:** Extract the address and data. Update the internal associative memory array (`ref_memory[addr] = data`). Do not perform a comparison.
  - **Read Transaction:** Extract the address and actual read data. Look up the expected data in the associative memory (`expected_data = ref_memory[addr]`). Compare the actual read data against the expected data and report pass/fail.

### Question 7: You are writing the `run_phase` comparison loop. Fill in the missing `get` calls and condition for a mismatch.

```systemverilog
task run_phase(uvm_phase phase);
  axi_seq_item expected_txn;
  axi_seq_item actual_txn;

  forever begin
    // 1. Get transactions from the FIFOs
    // YOUR CODE HERE:
    expected_fifo.get(expected_txn);
    // YOUR CODE HERE:
    actual_fifo.get(actual_txn);

    // 2. Compare the actual transaction data with the expected transaction data
    // YOUR CODE HERE:
    if (actual_txn.data != expected_txn.data) begin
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
- **Answer:** It depends on the DUT specifications, but typically, uninitialized memory reads return a known default value (like `0x00000000` or `'bx`). The scoreboard should check if the entry exists using `.exists()`. If it doesn't, it should compare the actual read data against the DUT's expected default uninitialized value. If it doesn't match the default value, it should flag an error. It should *not* just crash or throw an unexpected UVM error for the lookup itself.