# Checkpoint 8: Scoreboards - SOLUTIONS

## Task 1: Understanding Scoreboards

### Question 1: What is the main purpose of a scoreboard?
- **Solution:** To verify the correctness of the DUT by comparing the expected behavior (derived from the input stimulus) against the actual output behavior of the DUT.

### Question 2: Why do we use `uvm_analysis_imp_decl` macros when a scoreboard needs to receive transactions from multiple monitors?
- **Solution:** SystemVerilog does not support function overloading. Both monitors need to call a `write()` function on the scoreboard, but the scoreboard needs different logic for input vs. output transactions. The `_decl` macros create unique `write_<suffix>()` function names (like `write_master` and `write_slave`) so the scoreboard can implement both.

### Question 3: What is the difference between in-order and out-of-order checking? When would you use each?
- **Solution:**
  - **In-order:** Uses a FIFO/queue. The first transaction in is expected to be the first transaction out. Used for simple pipelines or non-reordering protocols.
  - **Out-of-order:** Uses an associative array (keyed by an ID, like an AXI transaction ID). Transactions can complete in any order. Used for complex interconnects, out-of-order execution, or tagged protocols.

---

## Task 2: Implement a Scoreboard

### Solution Implementation:

```systemverilog
  // write_master receives transactions going INTO the DUT
  virtual function void write_master(axi_seq_item txn);
    axi_seq_item expected_txn;

    // We clone the transaction because the monitor might reuse the object
    $cast(expected_txn, txn.clone());

    // Store it in the expected queue
    expected_queue.push_back(expected_txn);
    `uvm_info("SCB_MASTER", $sformatf("Stored expected transaction: ADDR=0x%0h, DATA=0x%0h", txn.addr, txn.wdata), UVM_HIGH)
  endfunction

  // write_slave receives transactions coming OUT OF the DUT
  virtual function void write_slave(axi_seq_item txn);
    axi_seq_item expected_txn;

    // Check for unexpected extra output
    if (expected_queue.size() == 0) begin
      `uvm_error("SCB_SLAVE", $sformatf("Received output transaction but expected queue is empty! ADDR=0x%0h", txn.addr))
      return;
    end

    // Pop the oldest expected transaction
    expected_txn = expected_queue.pop_front();

    // Compare expected vs actual
    if (expected_txn.compare(txn)) begin
      `uvm_info("SCB_MATCH", "Transaction matched successfully!", UVM_MEDIUM)
    end else begin
      `uvm_error("SCB_MISMATCH", $sformatf("Mismatch! Expected ADDR=0x%0h DATA=0x%0h, Got ADDR=0x%0h DATA=0x%0h",
                 expected_txn.addr, expected_txn.wdata, txn.addr, txn.wdata))
    end
  endfunction
```

---

## Task 3: Comparison Logic

### Question 4: Instead of manually comparing every field (e.g., `if (a.data == b.data && a.addr == b.addr)`), how does UVM simplify object comparison?
- **Solution:** By using the built-in `.compare()` method provided by `uvm_object` (which relies on the `uvm_field` macros or a custom `do_compare` implementation). For example: `if (expected.compare(actual))`.

### Question 5: What happens if the `write_slave` function is called, but the expected transaction queue is empty? How should your scoreboard handle this?
- **Solution:** It means the DUT output a transaction that was never requested (spurious data). The scoreboard should immediately flag an error (using ``uvm_error`) indicating an unexpected transaction was received, and usually return without trying to compare to avoid a null pointer exception or popping from an empty queue.
