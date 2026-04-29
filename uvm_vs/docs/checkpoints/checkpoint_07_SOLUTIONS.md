# Checkpoint 7: SOLUTIONS - Monitors and Scoreboards

## ✅ Question Answers

### 1. What is the main difference between a `uvm_driver` and a `uvm_monitor`?
**Correct Answer:**
- A **driver** is an active component that receives sequence items and drives the physical pin signals of the DUT.
- A **monitor** is a passive component that observes the physical pin signals and converts them back into sequence items. A monitor never drives signals.

### 2. Why does the monitor use an `uvm_analysis_port` instead of a `uvm_put_port` or returning a value?
**Correct Answer:**
An `uvm_analysis_port` implements a "broadcast" pattern. This allows the monitor to send the observed transaction to zero, one, or many subscribers (like scoreboards, coverage collectors, reference models) without knowing who they are or waiting for them to finish processing (it is non-blocking).

### 3. In the scoreboard, why do we need to use `\`uvm_analysis_imp_decl` if we have two monitors (e.g. expected and actual)?
**Correct Answer:**
By default, the `uvm_analysis_imp` requires the receiving component to implement a function named exactly `write()`. If a scoreboard receives transactions from two different sources (ports), it would need two `write()` functions, which is illegal in SystemVerilog. The `\`uvm_analysis_imp_decl` macro creates new port types that call custom-named functions (e.g., `write_expected()` and `write_actual()`), solving this problem.

### 4. When capturing a transaction in an AXI monitor, when should you sample the signals (e.g., AWADDR)?
**Correct Answer:**
You should sample the signals exactly when the AXI handshake occurs, which is when both `VALID` and `READY` are high on the positive edge of the clock.

### Verification Thought Experiment
**Question:** If a monitor observes a bus and sends a transaction via its analysis port, what happens if NO components are connected to that analysis port?

**Correct Answer:**
Nothing bad happens! The transaction is simply dropped. The `write()` method of an analysis port loops through its subscribers. If the list is empty, it returns immediately without error. This is a key feature of the analysis port, allowing the monitor to be reused even in environments where its output isn't needed.