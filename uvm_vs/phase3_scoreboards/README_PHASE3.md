# Phase 3: Monitors and Scoreboards

## 🎯 Learning Objectives
1. Understand the purpose of a `uvm_monitor` and how it differs from a driver.
2. Learn how to use `uvm_analysis_port` to broadcast transactions from a monitor.
3. Build a `uvm_scoreboard` to receive transactions from multiple monitors and verify data correctness.
4. Integrate the monitor and scoreboard into the `uvm_env`.
5. Grasp the difference between active and passive agents.

## 🗂️ Files in this Phase
- `axi_monitor.sv` - Practice file for building an AXI monitor (with TODOs).
- `axi_monitor_SOLUTIONS.sv` - Complete solution for the monitor.
- `axi_scoreboard.sv` - Practice file for building a basic scoreboard (with TODOs).
- `axi_scoreboard_SOLUTIONS.sv` - Complete solution for the scoreboard.
- `axi_env.sv` - Practice file for connecting the agent to the scoreboard (with TODOs).
- `axi_env_SOLUTIONS.sv` - Complete solution for the environment integration.

## 🚀 How to use
1. Start with `axi_monitor.sv` and fill in the TODOs.
2. Compare your work with `axi_monitor_SOLUTIONS.sv`.
3. Move on to `axi_scoreboard.sv` and repeat.
4. Finally, complete `axi_env.sv` to wire everything together.
5. Answer the corresponding checkpoints in `docs/checkpoints/` to test your knowledge!