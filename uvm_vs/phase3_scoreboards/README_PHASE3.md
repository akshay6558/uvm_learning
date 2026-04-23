# Phase 3: Monitors and Scoreboards

## 🎯 Learning Objectives

This phase focuses on the passive, observing components of a UVM environment: monitors and scoreboards. You will learn to:

1.  **Understand Monitor Roles:** How monitors passively observe interfaces, extract protocol information, and broadcast transactions.
2.  **Implement AXI Monitors:** Create a monitor that tracks the AXI handshake and assembles complete `axi_seq_item`s.
3.  **Understand Scoreboard Architecture:** Learn how scoreboards verify correctness by comparing observed outputs against predicted outputs or reference models.
4.  **Implement AXI Scoreboards:** Build a scoreboard that receives transactions from monitors, implements a simple memory model (or expected queue), and checks for correct data read/write behavior.
5.  **Use Analysis Ports:** Master the use of `uvm_analysis_port` and `uvm_analysis_imp` for component communication.

## 🗂️ File Structure

*   `README_PHASE3.md` - This guide.
*   `axi_monitor.sv` - Practice file for implementing the monitor (TODOs).
*   `axi_monitor_SOLUTIONS.sv` - Complete monitor implementation.
*   `axi_scoreboard.sv` - Practice file for implementing the scoreboard (TODOs).
*   `axi_scoreboard_SOLUTIONS.sv` - Complete scoreboard implementation.

## 📝 Instructions

1.  **Study the Theory:** Read `docs/concepts/02_monitor_implementation.md` and `docs/concepts/03_scoreboard_design.md`.
2.  **Monitor Practice:** Open `axi_monitor.sv` and complete the `TODO` sections to implement the AXI observing logic. Compare with `axi_monitor_SOLUTIONS.sv` when stuck.
3.  **Monitor Checkpoint:** Answer the questions in `docs/checkpoints/checkpoint_07.md` and check against the solutions.
4.  **Scoreboard Practice:** Open `axi_scoreboard.sv` and complete the `TODO` sections to implement the checking logic and analysis ports. Compare with `axi_scoreboard_SOLUTIONS.sv`.
5.  **Scoreboard Checkpoint:** Answer the questions in `docs/checkpoints/checkpoint_08.md` and check against the solutions.

## 🚀 Key Concepts

*   **Passive Observation:** Monitors never drive signals; they only sample.
*   **Broadcasting:** Monitors use analysis ports to send transactions to any interested subscriber (e.g., scoreboards, coverage collectors).
*   **Predict vs. Compare:** Scoreboards typically consist of a predictor (modeling expected behavior) and an evaluator (comparing actual vs. expected).
*   **TLM (Transaction Level Modeling):** Analysis ports are TLM mechanisms that allow components to communicate without direct dependencies.