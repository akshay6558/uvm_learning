# Checkpoint 8: Scoreboard Implementation (Solutions)

## Conceptual Questions

1. **Why does a scoreboard use a `uvm_tlm_analysis_fifo` instead of a standard `uvm_analysis_export`?**
   - Answer: The `uvm_tlm_analysis_fifo` has an infinite bounded buffer. Monitors can broadcast data as fast as they sample it, and the FIFO stores it safely until the scoreboard's `run_phase` loop is ready to process (`get()`) it, preventing data loss.

2. **In a simple memory testbench, what action should the scoreboard take when it receives a WRITE transaction?**
   - Answer: It should update its internal reference model (predictor) to mirror the state change that should have occurred in the DUT. For example, writing the data into an associative array at the specified address.

3. **In the same memory testbench, what action should the scoreboard take when it receives a READ transaction?**
   - Answer: It should look up the expected data from its reference model for the given address, and compare that expected data against the actual `rdata` contained in the received read transaction.

4. **What is the difference between "In-Order" and "Out-of-Order" checking in a scoreboard?**
   - Answer: In-order checking assumes responses arrive exactly in the same sequence as the requests were sent (often using standard queues). Out-of-order checking handles responses arriving in mixed sequences, requiring the scoreboard to match requests to responses using identifiers like addresses or tags (often using associative arrays).

## Practical Exercise

```systemverilog
// Write your snippet here:
if (expected_mem.exists(rx_item.addr)) begin
  if (rx_item.rdata == expected_mem[rx_item.addr]) begin
    `uvm_info("SCB_PASS", $sformatf("Addr 0x%0h matched: 0x%0h", rx_item.addr, rx_item.rdata), UVM_LOW)
  end else begin
    `uvm_error("SCB_FAIL", $sformatf("Addr 0x%0h mismatch! Exp: 0x%0h, Act: 0x%0h", rx_item.addr, expected_mem[rx_item.addr], rx_item.rdata))
  end
end else begin
  `uvm_warning("SCB_WARN", $sformatf("Read from unwritten address 0x%0h", rx_item.addr))
end
```
