# Phase 3: Analysis Components

## 🎯 Goal
Master observation, checking, and coverage collection in UVM using Monitors, Scoreboards, and Subscribers.

## 📚 Concepts Covered

1. **UVM Monitor (`uvm_monitor`)**
   - Passive observation of the physical interface.
   - Converts pin-level activity back into transaction-level objects (Analysis).
   - Broadcasts transactions using `uvm_analysis_port`.

2. **UVM Scoreboard (`uvm_scoreboard`)**
   - Receives transactions from the monitor(s).
   - Contains a predictor/reference model.
   - Compares expected vs. actual results.
   - Uses `uvm_analysis_imp` to receive data.

3. **UVM Subscriber / Coverage (`uvm_subscriber`)**
   - Implements `write()` method automatically.
   - Collects functional coverage on observed transactions.

4. **TLM (Transaction Level Modeling) Ports**
   - `uvm_analysis_port`: Broadcasts 1-to-many (like a radio tower).
   - `uvm_analysis_export`: Intermediate connection point.
   - `uvm_analysis_imp`: Receives the broadcast (must implement `write()`).

## 🛠️ Files to Complete

1. `axi_monitor.sv` (TODO 1-4)
2. `axi_scoreboard.sv` (TODO 5-8)
3. `axi_coverage.sv` (TODO 9-11)

## 📝 Checkpoint
- After completing the code, proceed to `../docs/checkpoints/checkpoint_07.md`.
