# Concept 5: Scoreboards and TLM

## What is a Scoreboard?

A scoreboard is the central checking mechanism in UVM. It receives transactions from monitors, implements the "expected" behavior of the DUT (the Golden Model), and compares actual outputs with expected outputs.

### Key Responsibilities:
1. **Prediction:** Determine what the DUT *should* do based on stimulus.
2. **Comparison:** Check if the DUT's actual output matches the prediction.
3. **Reporting:** Log PASS, FAIL, ERROR, and summary statistics.

## Transaction-Level Modeling (TLM)

To get data into a scoreboard, UVM uses TLM ports.

### TLM Analysis Ports vs. Exports
- **Analysis Port (`uvm_analysis_port`):** Used by a monitor to broadcast a transaction (`write()`). One port can connect to many listeners.
- **Analysis Export (`uvm_analysis_export` / `uvm_tlm_analysis_fifo`):** Used by a scoreboard or coverage collector to receive the broadcasted transactions.

### `uvm_tlm_analysis_fifo`
Since multiple transactions might arrive at different times (e.g., pipelined AXI transactions), scoreboards often use FIFOs. A monitor writes to the FIFO, and the scoreboard `get()`s from it in an orderly manner.

```systemverilog
// In Monitor:
ap.write(txn); // Broadcast transaction

// In Scoreboard (using FIFO):
m_fifo.get(txn); // Blocks until a transaction is available
```

## Creating a Reference Model

For a simple memory (like an AXI slave), the reference model is usually an associative array.
```systemverilog
bit [31:0] ref_memory [int]; // Address -> Data mapping
```

### Flow in an AXI Scoreboard
1. **Wait for Write Transaction:** If `write_enable == 1`, update `ref_memory[addr] = wdata`.
2. **Wait for Read Transaction:** If `write_enable == 0`, look up `ref_memory[addr]`.
3. **Compare:** Check if the read data `rdata` from the slave matches the expected data in `ref_memory[addr]`.
4. **Report:** Use `uvm_error` if they differ, `uvm_info` if they match.
