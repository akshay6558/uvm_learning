# Checkpoint 07: Monitors, TLM, and Scoreboards - SOLUTIONS

---

### Question 1: Monitor Responsibilities
Which of the following is NOT a typical responsibility of a UVM monitor?
a) Observing pin wiggles on the virtual interface.
b) Assembling observed signals into `uvm_sequence_item` objects.
c) Driving responses back to the DUT via the interface.
d) Broadcasting assembled transactions through an analysis port.

**Answer:** c) Driving responses back to the DUT via the interface.
**Explanation:** Monitors are strictly passive. They only observe. Driving data or responses is the responsibility of the Driver.

---

### Question 2: TLM Port vs Export
In a standard connection between a Monitor and a Scoreboard, which component holds the `uvm_analysis_port` and which holds the `uvm_analysis_export`?

**Answer:**
- The Monitor holds the `uvm_analysis_port` (the broadcaster).
- The Scoreboard holds the `uvm_analysis_export` (the receiver).

---

### Question 3: The Role of FIFOs
Why do we typically place `uvm_tlm_analysis_fifo` components inside the Scoreboard instead of just connecting the Monitor directly to a scoreboard export?

**Answer:**
Transactions from different monitors (e.g., Master and Slave) rarely arrive at the exact same simulation time. The Master monitor might see the request at time 10ns, but the Slave monitor might not see the response until time 50ns. The FIFOs act as buffers. They store the incoming transactions until the scoreboard's checking loop is ready to grab both and compare them simultaneously. Without FIFOs, if you connect directly to an export (using an `imp`), you are forced to process the transaction the exact moment the monitor calls `.write()`.

---

### Question 4: Blocking vs Non-Blocking
When the Scoreboard calls `master_fifo.get(txn);` in its `run_phase`, what happens if the FIFO is currently empty?
a) The simulation throws an error and stops.
b) The `get()` call returns immediately with `txn` set to null.
c) The process blocks (waits) at that line of code until a transaction arrives in the FIFO.
d) It skips the comparison and loops again.

**Answer:** c) The process blocks (waits) at that line of code until a transaction arrives in the FIFO.
**Explanation:** `get()` is a blocking method. This is a crucial feature for scoreboards, as it guarantees synchronization. The scoreboard thread will automatically pause and wait for data without needing complex synchronization flags.

---

### Question 5: Code Correction
The following code tries to connect a monitor to a scoreboard inside the environment's `connect_phase`. Identify and fix the error.

```systemverilog
function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  scoreboard.master_export.connect(agent.monitor.ap); // ERROR HERE
endfunction
```

**Correction:**
```systemverilog
function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  // Correct syntax: sender.port.connect(receiver.export);
  agent.monitor.ap.connect(scoreboard.master_export);
endfunction
```
**Explanation:** The TLM connection syntax requires that you call `.connect()` ON the port, and pass the export as the argument. Reading it left to right: "Agent's Monitor's AP connects to Scoreboard's Master Export."
