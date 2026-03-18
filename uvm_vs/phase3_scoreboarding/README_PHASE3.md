# Phase 3: Scoreboarding and Coverage

## Overview

Welcome to Phase 3 of the AXI UVM Learning Journey! In this phase, we transition from generating stimulus (sequences, drivers, sequencers) to analyzing the behavior of the DUT. We will learn how to check correctness (Scoreboarding) and track what we have tested (Coverage).

## Objectives

1.  **Understand Analysis Ports:** Learn how monitors broadcast transactions using `uvm_analysis_port` to components that need them (like scoreboards and coverage collectors).
2.  **Build a UVM Scoreboard:**
    *   Implement reference models.
    *   Use `uvm_tlm_analysis_fifo` to store transactions.
    *   Compare expected results with actual results.
    *   Handle out-of-order responses (relevant for AXI).
3.  **Implement Functional Coverage:**
    *   Create a `uvm_subscriber` or coverage component.
    *   Define `covergroups` and `coverpoints` for AXI transactions (address ranges, burst types, data patterns).
    *   Sample coverage when transactions occur.

## Directory Structure

```
phase3_scoreboarding/
├── README_PHASE3.md                  # This file
├── axi_scoreboard.sv                 # TODO: Implement scoreboard logic
├── axi_scoreboard_solution.sv        # Reference implementation
├── axi_coverage.sv                   # TODO: Implement coverage model
└── axi_coverage_solution.sv          # Reference implementation
```

## Related Documentation

*   **Concepts:**
    *   `docs/concepts/05_scoreboarding_basics.md`
    *   `docs/concepts/06_coverage_basics.md`
*   **Checkpoints:**
    *   `docs/checkpoints/checkpoint_07.md` (Scoreboarding)
    *   `docs/checkpoints/checkpoint_08.md` (Coverage)

## Instructions

1.  Read the concept documents in `docs/concepts/`.
2.  Open the practice files (`axi_scoreboard.sv` and `axi_coverage.sv`) and fill in the `// TODO` sections.
3.  Compare your implementation with the provided `_solution.sv` files.
4.  Test your knowledge by completing the checkpoints in `docs/checkpoints/`.
5.  Update `docs/learning_log.md` with your progress and any "ah-ha" moments!