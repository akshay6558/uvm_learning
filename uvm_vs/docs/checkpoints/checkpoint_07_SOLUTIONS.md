# Checkpoint 7 Solutions: Monitors and TLM

## Task 1: The Observer Pattern

1. **What is the primary difference between a Driver and a Monitor?**
   - **Driver:** Active. Wiggles pins, drives data onto the bus based on sequences.
   - **Monitor:** Passive. Only observes the bus, never drives signals, and converts pin-level activity back into transactions.

2. **Why do we use `uvm_analysis_port` instead of standard TLM ports (like put/get)?**
   - Analysis ports implement a 1-to-many broadcast (Observer pattern). A monitor shouldn't care who is listening. Standard ports (put/get) require exactly one producer and one consumer and involve handshaking.

3. **Can an analysis port have zero subscribers connected to it? Will it cause an error?**
   - Yes, it can have zero subscribers. It will NOT cause an error. The `write()` call will simply return immediately doing nothing.

---

## Task 2: Implementing the Connection

```systemverilog
virtual function void connect_phase(uvm_phase phase);
  // YOUR CODE HERE
  agent.monitor.ap.connect(scb.item_export);
endfunction
```

---

## Task 3: The `write()` Function Rule

**Question: What is wrong with this code and why?**
- **Answer:** The `write()` method in an analysis implementation MUST be a function, not a task. In SystemVerilog, functions execute in zero time and cannot contain delays (`#10`), event controls (`@posedge clk`), or blocking statements like `wait()`. Adding `#10` will cause a compilation error. If delays are needed, the transaction must be pushed to a queue (mailbox) and processed by a separate thread (task) running in the `run_phase`.
