# Phase 3: Monitors and Scoreboards

## 🎯 Learning Objectives

This phase focuses on the "Passive" and "Checking" components of a UVM testbench, which are essential for creating self-checking verification environments.

1.  **Monitors (`uvm_monitor`):**
    *   Learn how a monitor passively observes bus signals.
    *   Understand how to sample signals according to protocol rules (AXI Handshake).
    *   Learn how to package sampled signals into `uvm_sequence_item` transactions.
    *   Master `uvm_analysis_port` to broadcast transactions to other components.

2.  **Scoreboards (`uvm_scoreboard`):**
    *   Understand the role of the scoreboard in checking data integrity.
    *   Learn how to use `uvm_analysis_export` and `uvm_tlm_analysis_fifo` to receive transactions from monitors.
    *   Implement a reference model (e.g., an associative array to model memory).
    *   Compare predicted/expected results against actual results from the DUT (or simulated slave).

3.  **Environment Integration:**
    *   Learn how to connect a monitor's analysis port to a scoreboard's analysis export in the `uvm_env` connect phase.

## 🗂️ File Structure

*   `README_PHASE3.md`: This overview file.
*   `axi_monitor.sv`: Practice file for building an AXI monitor (with `// TODO` comments).
*   `axi_monitor_SOLUTION.sv`: Complete reference implementation of the AXI monitor.
*   `axi_scoreboard.sv`: Practice file for building an AXI scoreboard (with `// TODO` comments).
*   `axi_scoreboard_SOLUTION.sv`: Complete reference implementation of the AXI scoreboard.

## 📝 Required Reading (Theory)

Before starting the practice files, read the corresponding theory concepts in the main `docs/concepts/` directory:
*   `docs/concepts/02_monitors_and_analysis_ports.md`
*   `docs/concepts/03_scoreboards_and_tlm.md`

## ✅ Checkpoints

After reading the theory and attempting the practice files, test your knowledge with the checkpoints in the main `docs/checkpoints/` directory:
*   `checkpoint_07.md` (Monitors)
*   `checkpoint_08.md` (Scoreboards)

## 🚀 How to Proceed

1.  Read the theory documents.
2.  Open `axi_monitor.sv` and implement the `// TODO` sections.
3.  Open `axi_scoreboard.sv` and implement the `// TODO` sections.
4.  Answer the checkpoint questions to solidify your understanding.
5.  Compare your code and answers with the provided solution files.
