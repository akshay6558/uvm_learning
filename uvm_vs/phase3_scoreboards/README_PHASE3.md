# Phase 3: Monitors and Scoreboards

## 🎯 Learning Objectives

This phase focuses on passive components and data checking in UVM:
- Implementing an AXI Monitor to observe bus traffic
- Understanding UVM Analysis Ports and TLM communication
- Implementing an AXI Scoreboard to verify data integrity
- Comparing expected results with actual results
- Handling out-of-order responses (AXI ID tracking)

## 🗂️ Files to Work On

1. `axi_monitor.sv` - Passive component that observes interface signals and broadcasts transactions
2. `axi_scoreboard.sv` - Verification component that compares expected and actual data

## 📝 Instructions

1. Start with `axi_monitor.sv` and complete the `// TODO` sections to build the monitor logic.
2. Complete `checkpoint_07.md` to test your understanding of Monitors and Analysis Ports.
3. Move on to `axi_scoreboard.sv` and complete the `// TODO` sections to build the checking logic.
4. Complete `checkpoint_08.md` to test your understanding of Scoreboard Architecture.

## 🔍 References
- Theory concepts in `docs/concepts/05_monitors_and_analysis_ports.md`
- Theory concepts in `docs/concepts/06_scoreboard_architecture.md`
