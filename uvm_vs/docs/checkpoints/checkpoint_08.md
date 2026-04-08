# Checkpoint 8: Scoreboard Architecture

## Task 1: Scoreboard Logic

You are building a scoreboard for a memory.

### Questions:

1. **When a WRITE transaction is received, what should the scoreboard do?**
   - Answer:

2. **When a READ transaction is received, what should the scoreboard do?**
   - Answer:

3. **What should happen if the scoreboard receives a READ transaction for an address that was never written to?**
   - Answer:

---

## Task 2: Implementing the Reference Model

Write the SystemVerilog code inside the `write` function to handle a WRITE transaction. Update the associative array `expected_mem` and increment `num_writes`.

```systemverilog
virtual function void write(axi_seq_item trans);
  if (trans.write_enable) begin
    // YOUR CODE HERE

  end
endfunction
```

---

## Task 3: The Object Reference Problem

The monitor captures a transaction and writes it to the port:

```systemverilog
// Inside Monitor run_phase
trans.addr = 0x10;
trans.wdata = 0xAA;
ap.write(trans);

trans.addr = 0x20; // Reusing the same object!
trans.wdata = 0xBB;
ap.write(trans);
```

If the scoreboard pushes these transactions into a queue to process them later, what will be the values of the first transaction in the queue when it is eventually checked?

- Answer and explanation:
