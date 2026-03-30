# Checkpoint 7: SOLUTIONS - Monitors and Analysis Ports

## ✅ Question Answers

### 1. What is the primary difference between a driver and a monitor?
**Correct Answer:** A driver actively stimulates the DUT by driving signals on the virtual interface. A monitor passively observes the signals on the virtual interface without ever driving them. The driver executes sequences; the monitor reconstructs transactions from bus activity.

### 2. Why does a monitor use a `uvm_analysis_port` instead of a standard TLM blocking port?
**Correct Answer:** An analysis port is designed for broadcasting. It allows the monitor to send a transaction to zero, one, or multiple listeners (like scoreboards, coverage collectors) simultaneously. Crucially, the `write()` method of an analysis port is non-blocking, so the monitor isn't stalled waiting for a slow listener to process the transaction.

### 3. In a UVM Active Agent, which components are present? What about in a Passive Agent?
**Correct Answer:**
*   **Active Agent:** Contains a Sequencer, a Driver, AND a Monitor. It is responsible for driving traffic and observing the results.
*   **Passive Agent:** Contains ONLY a Monitor. It only observes traffic (often used when another master is driving the bus, or to observe a DUT's output interface without driving it).

### 4. When capturing a transaction in an AXI monitor, why is it important to wait for BOTH `valid` and `ready` to be high simultaneously?
**Correct Answer:** The AXI protocol defines a handshake mechanism. Data is only considered transferred (and valid) on the clock edge where both the sender asserts `valid` and the receiver asserts `ready`. Sampling before this handshake might capture intermediate or garbage data.

### 5. Where is a `uvm_analysis_port` instantiated and created? (Which phase?)
**Correct Answer:** The `uvm_analysis_port` is instantiated as a class property and created in the `build_phase` using `new()`.
```systemverilog
ap = new("ap", this); // Inside build_phase
```
