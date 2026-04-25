# Phase 3: Scoreboards and Analysis Ports

## 🎯 Phase 3 Overview

**Goal:** Understand how transactions are passed between components without blocking, and how to verify data correctness using scoreboards.

In the previous phases, we connected the sequencer and driver using blocking TLM ports (`get_next_item`, `item_done`, `get_response`). This is fine for synchronous, one-to-one component connections that control the flow of execution.

However, monitors need to passively observe traffic and broadcast it to any interested component (like scoreboards or coverage collectors) *without* blocking the monitor's execution if the receiver is slow.

**Key Concepts to Master:**
1. **Analysis Ports:** `uvm_analysis_port` for broadcasting (1-to-N).
2. **Analysis Exports/Imps:** `uvm_analysis_export` and `uvm_analysis_imp` for receiving.
3. **The `write()` Function:** The non-blocking function used by analysis ports to send data.
4. **Scoreboard Architecture:** Comparing expected behavior (from a predictor or master monitor) against actual behavior (from a slave monitor).
5. **UVM Macros:** `uvm_analysis_imp_decl` for handling multiple incoming analysis streams in a single component.

## 🗂️ File Structure

- `axi_scoreboard.sv` - Practice creating a scoreboard with two analysis imports.
- `axi_monitor_integration.sv` - Practice updating a monitor to broadcast transactions.
- `axi_scoreboard_SOLUTIONS.sv` - Complete solution for reference.
- `axi_monitor_integration_SOLUTIONS.sv` - Complete solution for reference.

## 📝 Tasks

1.  **Read Concept Document:** Start by reading `docs/concepts/05_scoreboards_analysis.md`.
2.  **Complete TODOs in Monitor:** Update `axi_monitor_integration.sv` to broadcast transactions.
3.  **Complete TODOs in Scoreboard:** Build the comparison logic in `axi_scoreboard.sv`.
4.  **Take Checkpoint 7:** Test your knowledge with `docs/checkpoints/checkpoint_07.md`.
