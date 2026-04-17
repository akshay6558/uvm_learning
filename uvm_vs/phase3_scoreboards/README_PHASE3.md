# Phase 3: Monitors and Scoreboards

## 🎯 Phase Goals
Master the passive side of UVM agents by implementing a monitor to observe traffic and a scoreboard to verify data integrity.

## 📚 Learning Objectives
1. Understand the difference between active and passive components.
2. Learn how to use UVM analysis ports and exports for broadcasting transactions.
3. Build an AXI Monitor that passively observes bus interfaces and captures transactions.
4. Implement an AXI Scoreboard with a predictor and an evaluator to check transaction correctness.
5. Learn the role of TLM (Transaction Level Modeling) FIFOs in synchronizing out-of-order responses.

## 🗂️ File Structure
```
phase3_scoreboards/
├── README_PHASE3.md                  # This file
├── axi_monitor.sv                    # Practice file: Implement AXI Monitor (TODO 1-4)
├── axi_scoreboard.sv                 # Practice file: Implement AXI Scoreboard (TODO 5-8)
├── axi_monitor_SOLUTIONS.sv          # Complete solution for reference
└── axi_scoreboard_SOLUTIONS.sv       # Complete solution for reference
```

## 🚀 Tasks
1. Read `docs/concepts/02_monitors_analysis_ports.md`
2. Complete `checkpoint_07.md`
3. Implement TODOs in `axi_monitor.sv`
4. Read `docs/concepts/03_scoreboards_predictors.md`
5. Complete `checkpoint_08.md`
6. Implement TODOs in `axi_scoreboard.sv`
