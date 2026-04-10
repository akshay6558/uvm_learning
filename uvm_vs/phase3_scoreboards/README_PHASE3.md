# Phase 3: TLM Communication & Scoreboards

## 🎯 Learning Objectives

In this phase, we will focus on the observation and checking components of the UVM testbench:
1.  **Monitors:** Passively observing bus activity and translating it into transaction items.
2.  **TLM (Transaction Level Modeling):** Using Analysis Ports to broadcast transactions from monitors.
3.  **Scoreboards:** Receiving transactions from multiple sources (e.g., Master and Slave monitors), storing them using TLM Analysis FIFOs, and comparing them to verify correctness.
4.  **Coverage (Introduction):** Starting to think about where and how to sample coverage.

## 🗂️ File Structure

This phase introduces the following components:

-   `axi_monitor.sv` / `axi_monitor_SOLUTIONS.sv`: The component that watches the AXI interface.
-   `axi_scoreboard.sv` / `axi_scoreboard_SOLUTIONS.sv`: The component that checks data integrity.

## 🛠️ Instructions

1.  Start by reviewing the concepts in `docs/concepts/05_tlm_communication.md` and `docs/concepts/06_scoreboard_design.md`.
2.  Open the practice files (`axi_monitor.sv`, `axi_scoreboard.sv`) and complete the `// TODO` sections.
3.  Compare your implementation with the `_SOLUTIONS.sv` files.
4.  Complete the Checkpoint 7 questions in `docs/checkpoints/checkpoint_07.md`.
