# Phase 3: Scoreboards and TLM Communication

## 🎯 Learning Objectives

In this phase, the focus shifts from stimulating the design to verifying its behavior. You will learn:

1. **TLM (Transaction Level Modeling) Basics:**
   - Understanding `uvm_analysis_port` and `uvm_analysis_export`
   - How transactions move from Monitors to Scoreboards

2. **Monitor Implementation:**
   - Observing bus signals passively
   - Converting pin-level wiggles back into transaction objects
   - Broadcasting observed transactions

3. **Scoreboard Implementation:**
   - Receiving transactions from multiple sources
   - Implementing predictors/reference models
   - Comparing expected vs. actual transactions
   - Reporting errors

## 📁 Directory Structure

- `axi_monitor.sv`: Practice file to implement a passive monitor.
- `axi_scoreboard.sv`: Practice file to implement transaction comparison.
- `*_SOLUTIONS.sv`: Complete reference implementations.

## 🚀 Tasks

1. Complete the TODOs in `axi_monitor.sv`.
2. Complete the TODOs in `axi_scoreboard.sv`.
3. Review concepts in `docs/concepts/` and complete checkpoints `07` and `08`.
