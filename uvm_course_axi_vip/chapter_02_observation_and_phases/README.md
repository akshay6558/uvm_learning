# Chapter 2: Observation & Phases

## 🎯 Goal
Understand the UVM phasing mechanism, how to extract and verify data safely, and why UVM objections are crucial for preventing a simulation from ending prematurely while data is still in flight.

## 📖 Theory

### 1. The UVM Monitor
While the Driver focuses on *sending* stimulus to the DUT, the **Monitor** passively observes the bus interface. It reconstructs pin-level activity back into `uvm_sequence_item` objects.
* **Why it matters:** The Driver only knows what it was *told* to drive. The Monitor records what *actually* happened on the bus. All scoreboards and coverage collectors use data from the Monitor.
* **Passive vs. Active:** An "Active" agent contains a Sequencer, Driver, and Monitor. A "Passive" agent only contains a Monitor (useful for observing internal interfaces or when another component is driving).

### 2. End-of-Test Problem (Standard SV vs. UVM)
**Standard SystemVerilog:** You usually rely on `#delays` or waiting for an event to end the test (`$finish`). But what if a test ends while the last transaction is still moving through a pipeline or being checked? You lose data or miss bugs.

**UVM Objections:** UVM uses a built-in reference counting mechanism called Objections.
1. `raise_objection()`: "I am starting something important. Do not end the test!"
2. `drop_objection()`: "I am done. You can end the test if everyone else is also done."
The test ends only when all raised objections across all components are dropped.

**Drain Time:** `set_drain_time()` adds a crucial buffer. When all objections reach 0, UVM waits for the "drain time" before ending the phase. This allows last-minute, in-flight data (e.g., the response to the very last write) to propagate to the Monitor and Scoreboard.

### 3. Phasing for Data Verification
UVM is divided into distinct, synchronized phases to enforce order (e.g., you can't run the test before the components are connected).

The most important phases for data analysis occur *after* the `run_phase` (where time advances):
1. **`extract_phase`:** Gather data from components. (e.g., Read final registers, collect leftover data in FIFOs).
2. **`check_phase`:** Perform final assertions or comparisons. (e.g., "Did the Scoreboard match exactly 100 transactions?").
3. **`report_phase`:** Print final pass/fail results.

These phases do not consume time (`#0`). They are essential for ensuring that no data was left unverified at the exact moment the simulation finished.

---

## 🚦 Checkpoints
Test your understanding before diving into the code.
Open `checkpoints.md` and answer the questions. Check your answers in `checkpoints_solutions.md`.

---

## 💻 Practice
Navigate to the `practice/` directory.

### Your Tasks:
1. **`axi_monitor.sv`**: Implement a monitor that passively observes the AXI interface, reconstructs the `uvm_sequence_item`, and broadcasts it via an analysis port. Use `check_phase` to verify a transaction count.
2. **`test_with_objections.sv`**: Implement a test that properly raises/drops objections around the sequence execution, and configures a drain time to capture final in-flight data.

*Look for the `// TODO` comments in the code.*

Compare your implementation with the reference code in the `solutions/` directory!