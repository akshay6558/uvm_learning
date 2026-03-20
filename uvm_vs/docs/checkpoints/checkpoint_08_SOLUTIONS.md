# Checkpoint 8: SOLUTIONS - UVM Scoreboards

## Task 1: Scoreboard Fundamentals

1.  **Why do scoreboards typically use `uvm_tlm_analysis_fifo` instead of directly implementing the `write()` function from an analysis export?**
    *   **Solution:** Analysis ports continuously push data. If the scoreboard is directly connected to a `write()` export, it might lose transactions if it cannot process them fast enough or if it needs to wait for corresponding transactions from another port. `uvm_tlm_analysis_fifo` buffers these incoming transactions and provides a blocking `get()` method so the scoreboard can manage the flow.

2.  **What is the purpose of the `check_phase` in a UVM Scoreboard?**
    *   **Solution:** The `check_phase` runs after the main simulation loop (`run_phase`). Its primary purpose is to ensure no expected transactions were lost. It typically checks if the `exp_fifo` (or associative array of expected transactions) is empty. If it isn't, the DUT failed to process some inputs or dropped them.

3.  **If a DUT reorders transactions (e.g., processes out-of-order), how should the scoreboard store expected transactions for comparison?**
    *   **Solution:** It should use an associative array (hash map or dictionary) keyed by a unique identifier (like transaction ID, address, or tag). The scoreboard stores the expected transaction in the array when it arrives. When an actual transaction arrives, it looks up the expected transaction using its ID, compares them, and removes it from the array.

## Task 2: Architecture Diagram

Draw a simple ASCII block diagram showing how a Master Agent (Active), a Slave Agent (Passive), and a Scoreboard are connected using TLM.

### Solutions:

```
[Master Agent (Active)]
  |-> [Sequencer] --> [Driver] ---> (Bus Interface)
  |-> [Monitor] --------------------> [Scoreboard exp_fifo] (Analysis Port)

[Slave Agent (Passive)]
  |-> [Monitor] --------------------> [Scoreboard act_fifo] (Analysis Port)
```
*(Diagrams can vary, but the key is that monitors from both agents connect to the scoreboard via analysis ports to exports/FIFOs).*

## Task 3: Debugging Mismatches

You are debugging a test failure where the scoreboard reports a mismatch.

**Scoreboard Log:**
```
[UVM_ERROR] @ 15000: uvm_test_top.env.scoreboard [SCOREBOARD] Mismatch!
Expected:
  addr: 'h100
  data: 'hDEADBEEF
  write_enable: 1
Actual:
  addr: 'h100
  data: 'h00000000
  write_enable: 1
```

**What are two possible root causes for this failure?**

### Solutions:
1.  **DUT Bug:** The DUT failed to store or transmit the data correctly for address 'h100, resulting in 'h00000000 being observed on the actual output monitor.
2.  **Monitor Bug (Timing/Sampling):** The passive monitor (actual) sampled the data too early or too late (e.g., before the data was valid on the bus), leading it to read 'h00000000 instead of the actual data 'hDEADBEEF.
3.  **Scoreboard Mapping Logic:** The scoreboard incorrectly associated the expected transaction for address 'h100 with an actual transaction that was meant for a different operation (e.g., a read that returned 0).