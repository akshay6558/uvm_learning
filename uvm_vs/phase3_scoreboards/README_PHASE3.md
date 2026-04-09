# Phase 3: Scoreboards and TLM Communication

## 🎯 Learning Objectives

In this phase, you will learn:
1. **Transaction Level Modeling (TLM):** How components communicate without knowing about each other.
2. **Analysis Ports & Exports:** Broadcasting transactions from monitors to scoreboards.
3. **Scoreboard Architecture:** Comparing expected results against actual results.
4. **Coverage Collectors:** Implementing functional coverage to measure test completeness.
5. **Data Structures for Scoreboards:** Using FIFOs and associative arrays for out-of-order transactions.

## 🗂️ File Structure

```
phase3_scoreboards/
├── README_PHASE3.md                  # This file
├── axi_scoreboard.sv                 # Practice: Implement AXI scoreboard
├── axi_scoreboard_SOLUTIONS.sv       # Solution for scoreboard
├── axi_coverage.sv                   # Practice: Implement coverage collector
└── axi_coverage_SOLUTIONS.sv         # Solution for coverage collector
```

## 📚 Theory to Read First
- `docs/concepts/02_tlm_communication.md`
- `docs/concepts/03_scoreboard_architecture.md`

## ✅ Checkpoints
- `docs/checkpoints/checkpoint_07.md` (TLM Concepts)
- `docs/checkpoints/checkpoint_08.md` (Scoreboard & Coverage)

## 🛠️ Tasks
1. Complete `axi_scoreboard.sv` (TODO 1-4)
2. Complete `axi_coverage.sv` (TODO 1-3)
3. Answer Checkpoint 07 and 08 questions.