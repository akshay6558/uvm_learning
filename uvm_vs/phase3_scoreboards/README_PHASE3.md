# Phase 3: Monitors and Scoreboards

## 🎯 Learning Objectives
In this phase, we will focus on the passive components of the UVM testbench:
1.  **Monitors:** How to observe interface signals without driving them.
2.  **Analysis Ports:** How to broadcast transactions from monitors to other components (like scoreboards and coverage collectors).
3.  **Scoreboards:** How to receive expected and actual transactions, compare them, and report results.
4.  **FIFOs/TLM:** How to buffer transactions between monitors and scoreboards.

## 🗂️ Files in this Phase
- `axi_monitor.sv` - Practice file for implementing an AXI monitor.
- `axi_monitor_SOLUTIONS.sv` - Complete solution for the AXI monitor.
- `axi_scoreboard.sv` - Practice file for implementing an AXI scoreboard.
- `axi_scoreboard_SOLUTIONS.sv` - Complete solution for the AXI scoreboard.

## 📝 Instructions
1.  Read the new concepts in `docs/concepts/02_analysis_ports_and_monitors.md` and `docs/concepts/03_scoreboards.md`.
2.  Open `axi_monitor.sv` and complete the `TODO` sections. Compare with `axi_monitor_SOLUTIONS.sv` when done.
3.  Complete `docs/checkpoints/checkpoint_07.md` and check your answers.
4.  Open `axi_scoreboard.sv` and complete the `TODO` sections. Compare with `axi_scoreboard_SOLUTIONS.sv` when done.
5.  Complete `docs/checkpoints/checkpoint_08.md` and check your answers.
