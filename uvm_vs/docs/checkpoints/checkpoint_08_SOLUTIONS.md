# Checkpoint 08 Solutions: SystemVerilog Assertions & Coverage

## Answers

**Q1: What is the primary difference between an immediate assertion and a concurrent assertion?**
**Answer:** Immediate assertions evaluate instantly like an `if` statement and do not depend on a clock edge. Concurrent assertions span across multiple clock cycles, track temporal properties, and evaluate continuously alongside the clock.

**Q2: Write a concurrent assertion property that checks: "If signal `start` goes high, signal `done` must go high exactly 5 clock cycles later."**
**Answer:**
```systemverilog
property p_start_done;
  @(posedge clk) start |-> ##5 done;
endproperty
```

**Q3: Why do we use covergroups and bins instead of just looking at the random values generated in the transcript log?**
**Answer:** Covergroups provide an automated, measurable, and cumulative metric (a percentage) to prove that specific features and edge cases have been tested over time. Looking at a log is manual, error-prone, and doesn't provide a systematic sign-off metric.

**Q4: Define a coverpoint for a 2-bit variable `mode` with bins for "idle" (0), "read" (1), and "write" (2).**
**Answer:**
```systemverilog
coverpoint mode {
  bins idle  = {0};
  bins read  = {1};
  bins write = {2};
}
```
