# Checkpoint 7: Monitor Architecture - SOLUTIONS

## Answers

1. **True or False: A monitor is allowed to drive signals on the virtual interface to initiate a transaction.**
   - **Answer:** False. A monitor is strictly passive. It only observes signals and never drives them. Driving signals is the responsibility of the driver.

2. **Which UVM port type is best suited for a monitor to send captured transactions to multiple components (like a scoreboard and a coverage collector) simultaneously?**
   - **Answer:** An `uvm_analysis_port`. Unlike standard TLM ports, an analysis port allows broadcasting to zero, one, or multiple connected subscribers without blocking.

3. **In a typical monitor `run_phase()`, what is the primary purpose of the infinite loop (`forever begin ... end`)?**
   - **Answer:** The primary purpose is to continuously observe the interface. It loops infinitely to detect and capture every transaction that occurs on the bus as long as the simulation is running.

4. **Explain the difference between an Active Agent and a Passive Agent in UVM.**
   - **Answer:** An **Active Agent** contains a driver, a sequencer, and a monitor. It is used to drive stimulus to the DUT. A **Passive Agent** contains only a monitor. It only observes the interface and is used when another component (like a different master or the DUT itself) is driving the bus.

5. **In the provided `axi_monitor.sv` exercise, why do we wait for both `vif.awvalid` and `vif.awready` to be high before capturing a write transaction?**
   - **Answer:** In the AXI protocol, a handshake only occurs when both the `VALID` signal (from the master) and the `READY` signal (from the slave) are high simultaneously on a clock edge. Waiting for both ensures we capture an actual, accepted transaction, not just a pending request.
