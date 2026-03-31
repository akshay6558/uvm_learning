# Phase 3: Scoreboards & Analysis Ports

## 🎯 Learning Objectives
By the end of this phase, you should understand:
1. **TLM Analysis Ports:** How components broadcast data without knowing who receives it.
2. **Analysis Exports & Imp Ports:** How to receive and process broadcasted data.
3. **UVM Scoreboard Architecture:** How to build a comparator that checks actual vs. expected results.
4. **Predictor Logic:** How to generate expected transactions based on stimulus.
5. **Environment Connectivity:** Connecting monitors to scoreboards in the UVM environment.

## 🗂️ File Structure
- `axi_monitor.sv` / `axi_monitor_SOLUTION.sv`: Demonstrates how a monitor broadcasts transactions using an analysis port.
- `axi_scoreboard.sv` / `axi_scoreboard_SOLUTION.sv`: Demonstrates a scoreboard receiving data from analysis exports, predicting expected results, and comparing them.
- `axi_env.sv` / `axi_env_SOLUTION.sv`: Demonstrates connecting the monitor's analysis port to the scoreboard's analysis export during the connect phase.

## 📝 Instructions
1. Review the concepts in `docs/concepts/02_analysis_ports.md` and `docs/concepts/03_scoreboards.md`.
2. Complete the `// TODO` items in the practice files within this directory.
3. Compare your code against the provided `_SOLUTION.sv` files.
4. Answer the checkpoint questions in `docs/checkpoints/checkpoint_07.md` and `docs/checkpoints/checkpoint_08.md`.
