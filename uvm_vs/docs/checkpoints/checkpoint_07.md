# Checkpoint 07: Monitors, TLM, and Scoreboards

**Instructions:** Answer the following questions to verify your understanding of UVM observation and checking components.

---

### Question 1: Monitor Responsibilities
Which of the following is NOT a typical responsibility of a UVM monitor?
a) Observing pin wiggles on the virtual interface.
b) Assembling observed signals into `uvm_sequence_item` objects.
c) Driving responses back to the DUT via the interface.
d) Broadcasting assembled transactions through an analysis port.

**Your Answer:**


### Question 2: TLM Port vs Export
In a standard connection between a Monitor and a Scoreboard, which component holds the `uvm_analysis_port` and which holds the `uvm_analysis_export`?

**Your Answer:**


### Question 3: The Role of FIFOs
Why do we typically place `uvm_tlm_analysis_fifo` components inside the Scoreboard instead of just connecting the Monitor directly to a scoreboard export?

**Your Answer:**


### Question 4: Blocking vs Non-Blocking
When the Scoreboard calls `master_fifo.get(txn);` in its `run_phase`, what happens if the FIFO is currently empty?
a) The simulation throws an error and stops.
b) The `get()` call returns immediately with `txn` set to null.
c) The process blocks (waits) at that line of code until a transaction arrives in the FIFO.
d) It skips the comparison and loops again.

**Your Answer:**


### Question 5: Code Correction
The following code tries to connect a monitor to a scoreboard inside the environment's `connect_phase`. Identify and fix the error.

```systemverilog
function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  scoreboard.master_export.connect(agent.monitor.ap);
endfunction
```

**Your Correction:**

---
