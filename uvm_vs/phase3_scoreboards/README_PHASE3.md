# Phase 3: Scoreboards and Predictors

## 🎯 Phase Goals
- Understand TLM (Transaction Level Modeling) Analysis Ports and Exports.
- Implement Reference Models (Predictors) to generate expected transactions.
- Implement Scoreboards to compare expected vs actual transactions.
- Connect Agents, Predictors, and Scoreboards inside an Environment.

## 🗂️ Files to Implement

You will be implementing the following components. Practice files have `// TODO` comments for you to fill out. Solutions are provided in the `*_SOLUTIONS.sv` files.

1. **`axi_predictor.sv`**
   - Implements a reference model that receives stimulus and predicts the expected AXI response.
2. **`axi_scoreboard.sv`**
   - Receives actual transactions from the monitor and expected transactions from the predictor.
   - Compares them and reports matches/mismatches.
3. **`axi_env.sv`**
   - Connects the monitor's analysis port to the predictor and scoreboard.

## 📚 Concepts Covered
- `uvm_analysis_port`
- `uvm_analysis_export`
- `uvm_tlm_analysis_fifo`
- Reference Model Design
- `write()` methods

## ✅ Checkpoints
- `checkpoint_07.md`: Focuses on Analysis Ports.
- `checkpoint_08.md`: Focuses on Scoreboard and Predictor implementation.
