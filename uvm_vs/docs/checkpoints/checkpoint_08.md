# Checkpoint 8: UVM Scoreboards

## Task 1: Scoreboard Fundamentals

Answer the following questions:

1.  **Why do scoreboards typically use `uvm_tlm_analysis_fifo` instead of directly implementing the `write()` function from an analysis export?**
    *   *Your Answer:*

2.  **What is the purpose of the `check_phase` in a UVM Scoreboard?**
    *   *Your Answer:*

3.  **If a DUT reorders transactions (e.g., processes out-of-order), how should the scoreboard store expected transactions for comparison?**
    *   *Your Answer:*

## Task 2: Architecture Diagram

Draw a simple ASCII block diagram showing how a Master Agent (Active), a Slave Agent (Passive), and a Scoreboard are connected using TLM.

```
[Your Diagram Here]
```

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
1.
2.

## Verification

Review your answers with the solutions in `checkpoint_08_SOLUTIONS.md`.