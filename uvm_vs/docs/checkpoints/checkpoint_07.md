# Checkpoint 7: Monitor Architecture

Review your understanding of UVM Monitors.

## Questions

1. True or False: A monitor is allowed to drive signals on the virtual interface to initiate a transaction.
   - Answer:

2. Which UVM port type is best suited for a monitor to send captured transactions to multiple components (like a scoreboard and a coverage collector) simultaneously?
   - Answer:

3. In a typical monitor `run_phase()`, what is the primary purpose of the infinite loop (`forever begin ... end`)?
   - Answer:

4. Explain the difference between an Active Agent and a Passive Agent in UVM.
   - Answer:

5. In the provided `axi_monitor.sv` exercise, why do we wait for both `vif.awvalid` and `vif.awready` to be high before capturing a write transaction?
   - Answer:
