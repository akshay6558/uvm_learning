# Phase 3: Scoreboarding and Coverage

## 🎯 Phase Overview
This phase focuses on the passive aspects of the UVM testbench: collecting data, verifying correctness (Scoreboarding), and measuring verification progress (Coverage).

## 🗂️ Files in this Phase
- `README_PHASE3.md` - This overview document.
- `axi_scoreboard.sv` - Practice file for implementing a UVM scoreboard.
- `axi_scoreboard_solution.sv` - Completed scoreboard implementation for reference.
- `axi_coverage.sv` - Practice file for implementing a UVM subscriber to collect functional coverage.
- `axi_coverage_solution.sv` - Completed coverage implementation for reference.

## 📝 Learning Objectives
1. Understand the role of `uvm_scoreboard` in verifying data integrity.
2. Implement TLM analysis exports to receive transactions from monitors.
3. Use queues and associative arrays to store expected data.
4. Compare expected vs. actual transactions and report errors.
5. Understand the role of `uvm_subscriber` in coverage collection.
6. Define covergroups and coverpoints to measure functional coverage.

## 🔗 Related Documentation
- `docs/concepts/05_scoreboarding_basics.md`
- `docs/concepts/06_coverage_basics.md`
- `docs/checkpoints/checkpoint_07.md` (Scoreboarding)
- `docs/checkpoints/checkpoint_08.md` (Coverage)
