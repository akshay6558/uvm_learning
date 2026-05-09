# Phase 3: Monitors and Scoreboards

## 🎯 Phase Goals
Master passive components in the UVM testbench, specifically focusing on observing transactions (Monitors) and verifying data correctness (Scoreboards).

## 📚 Learning Objectives
1. **Monitors:**
   - Understand the role of passive observation in an agent.
   - Learn how to sample interface signals precisely based on clock and protocol (AXI).
   - Master the use of `uvm_analysis_port` to broadcast sampled transactions.
2. **Scoreboards:**
   - Understand the `uvm_scoreboard` component and its role in checking data integrity.
   - Learn how to connect analysis ports to analysis exports (`uvm_tlm_analysis_fifo`, `uvm_analysis_imp`).
   - Implement reference models or expected data generation.
   - Master data comparison strategies (in-order, out-of-order) and reporting mismatches.
3. **TLM Communication:**
   - Understand the basics of Transaction Level Modeling (TLM) for component-to-component communication, specifically analysis ports.

## 🗂️ Files in this Phase
- `axi_monitor.sv`: Practice file for implementing the AXI monitor.
- `axi_scoreboard.sv`: Practice file for implementing the basic data checking scoreboard.
- `*_SOLUTIONS.sv`: Reference implementations for checking your work.

## 🚀 Getting Started
1. Read the new concept files in `docs/concepts/`.
2. Complete the TODOs in `axi_monitor.sv`.
3. Complete the TODOs in `axi_scoreboard.sv`.
4. Take Checkpoints 07 and 08 in `docs/checkpoints/` to test your understanding.
