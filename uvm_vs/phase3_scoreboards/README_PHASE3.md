# Phase 3: Monitors & Scoreboards

## 🎯 Learning Objectives

This phase focuses on passive components of the UVM testbench, specifically observing, analyzing, and verifying transactions on the interface without interfering with the data flow.

By the end of this phase, you will understand:
1. **Monitors:** How to passively sample interface signals and assemble UVM transactions.
2. **Analysis Ports:** How to broadcast transactions from the monitor to other components (like scoreboards and coverage collectors).
3. **Scoreboards:** How to compare expected transactions (from a reference model) against actual transactions (from the DUT).
4. **TLM (Transaction Level Modeling) FIFOs:** How to safely buffer transactions between components.

## 🗂️ File Structure

- `axi_monitor.sv` - Practice file with TODOs for implementing the AXI monitor.
- `axi_monitor_SOLUTIONS.sv` - Completed solution for the AXI monitor.
- `axi_scoreboard.sv` - Practice file with TODOs for implementing the AXI scoreboard.
- `axi_scoreboard_SOLUTIONS.sv` - Completed solution for the AXI scoreboard.

## 📝 Assignments

1. Read the theory concepts in `docs/concepts/05_monitor_architecture.md` and `docs/concepts/06_scoreboard_design.md`.
2. Complete the TODOs in `axi_monitor.sv`. Compare your code with the provided solution.
3. Complete the TODOs in `axi_scoreboard.sv`. Compare your code with the provided solution.
4. Answer Checkpoints 7 and 8 in `docs/checkpoints/` to test your understanding.
