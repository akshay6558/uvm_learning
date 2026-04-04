# Phase 3: Scoreboards and Predictors

## 🎯 Learning Objectives
This phase focuses on the analysis part of UVM. By the end of this phase, you will understand:
1.  **TLM (Transaction Level Modeling) Analysis Ports**: How components communicate without being directly connected in the testbench hierarchy.
2.  **Predictors (Reference Models)**: How to create a golden model that predicts the expected output for a given input.
3.  **Scoreboards**: How to compare actual responses from the DUT with expected responses from the Predictor.
4.  **UVM FIFO**: How to safely buffer transactions between components operating at different speeds.

## 🗂️ Structure
```
uvm_vs/phase3_scoreboards/
├── README_PHASE3.md                  # This file
├── axi_predictor.sv                  # Reference model predicting expected output
├── axi_predictor_SOLUTIONS.sv        # Reference model (solution)
├── axi_scoreboard.sv                 # Compares expected vs actual
└── axi_scoreboard_SOLUTIONS.sv       # Compares expected vs actual (solution)
```

## 📝 Flow
1.  Read `docs/concepts/05_scoreboard_basics.md` and `06_tlm_analysis_ports.md`.
2.  Complete `docs/checkpoints/checkpoint_07.md`.
3.  Implement `axi_predictor.sv` by completing the TODOs.
4.  Complete `docs/checkpoints/checkpoint_08.md`.
5.  Implement `axi_scoreboard.sv` by completing the TODOs.
6.  Compare your implementation against the `_SOLUTIONS.sv` files.

## 💡 Key UVM Components Introduced
-   `uvm_analysis_port`
-   `uvm_analysis_imp`
-   `uvm_tlm_analysis_fifo`
-   `write()` function
-   `uvm_scoreboard`
