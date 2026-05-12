# Phase 3: Monitors and Scoreboards

## 🎯 Learning Objectives
- Build non-intrusive `uvm_monitor` components that observe interface signals.
- Implement TLM (Transaction Level Modeling) Analysis Ports to broadcast captured transactions.
- Develop `uvm_scoreboard` components to verify DUT (Design Under Test) behavior.
- Understand the integration of Predictors (Reference Models) with Checkers.

## 🗂️ Files in this Phase
- `axi_monitor.sv`: Passive component observing AXI interface activity.
- `axi_scoreboard.sv`: Central checking component receiving data from monitors.
- Solution files (`*_SOLUTIONS.sv`): Reference implementations for self-correction.

## 🛠️ Tasks
1. Complete `TODO 1-3` in `axi_monitor.sv`.
2. Complete `TODO 4-6` in `axi_scoreboard.sv`.
3. Complete Checkpoints 07 and 08 in the `docs/checkpoints` directory.
