# Checkpoint 8 Solutions: Scoreboard Architecture

## Task 1: Scoreboard Logic

1. **When a WRITE transaction is received, what should the scoreboard do?**
   - Update its internal reference model (e.g., store `wdata` at `addr` in the associative array).

2. **When a READ transaction is received, what should the scoreboard do?**
   - Look up the expected data for that `addr` in the reference model. Compare the expected data with the actual `rdata` received in the transaction. Report a match or mismatch.

3. **What should happen if the scoreboard receives a READ transaction for an address that was never written to?**
   - It should report a warning or error for an "uninitialized read," depending on the system specs (often memories return 'X or a default value like 0, but reading uninitialized memory is usually a bug in the test/software).

---

## Task 2: Implementing the Reference Model

```systemverilog
virtual function void write(axi_seq_item trans);
  if (trans.write_enable) begin
    // YOUR CODE HERE
    expected_mem[trans.addr] = trans.wdata;
    num_writes++;
  end
endfunction
```

---

## Task 3: The Object Reference Problem

- **Answer:** The first transaction in the queue will have `addr = 0x20` and `wdata = 0xBB`.
- **Explanation:** In SystemVerilog, class handles are references (pointers). By reusing the same `trans` object and calling `ap.write(trans)`, the monitor is just passing a pointer to the *same memory location* twice. When the monitor modifies the object the second time, the scoreboard sees the change because it holds a pointer to that exact same object. **Solution:** The monitor must either `clone()` the transaction before writing, or `create` a new transaction object for every capture.
