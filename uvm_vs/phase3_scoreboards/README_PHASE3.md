# Phase 3: Monitors and Scoreboards

## 🎯 Learning Objectives

In this phase, we will focus on passive verification components:

1. **Monitors:** Understanding how to observe interface activity without driving it.
2. **Analysis Ports:** Learning how to broadcast transactions from monitors to other components using `uvm_analysis_port`.
3. **Scoreboards:** Implementing checking logic to verify DUT behavior against an expected model.
4. **Analysis FIFOs:** Using `uvm_tlm_analysis_fifo` to store transactions in the scoreboard for later comparison.

## 🗂️ File Structure

- `axi_monitor.sv` - Practice file for implementing an AXI monitor.
- `axi_monitor_SOLUTIONS.sv` - Complete solution for the monitor.
- `axi_scoreboard.sv` - Practice file for implementing an AXI scoreboard.
- `axi_scoreboard_SOLUTIONS.sv` - Complete solution for the scoreboard.

## 📝 Instructions

1. Start with `axi_monitor.sv` and complete the `// TODO` sections to build a functional monitor that observes the AXI interface and broadcasts transactions.
2. Compare your implementation with `axi_monitor_SOLUTIONS.sv`.
3. Move on to `axi_scoreboard.sv` and implement the checking logic using analysis exports and FIFOs.
4. Compare your implementation with `axi_scoreboard_SOLUTIONS.sv`.
5. Review the theory in `docs/concepts/02_monitors_and_analysis_ports.md` and `docs/concepts/03_scoreboards_and_fifos.md`.
6. Complete Checkpoints 07 and 08 in `docs/checkpoints/` to test your understanding.
