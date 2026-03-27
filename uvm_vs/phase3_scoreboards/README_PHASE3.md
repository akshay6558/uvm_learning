# Phase 3: Scoreboards & Data Integrity

## 🎯 Learning Objectives

This phase focuses on understanding and implementing UVM scoreboards to verify data integrity between a master and slave in an AXI context. By the end of this phase, you will learn:

1. **Scoreboard Basics**: What a scoreboard does, how it fits into the UVM environment, and the `uvm_scoreboard` base class.
2. **TLM (Transaction Level Modeling) FIFOs**: Using `uvm_tlm_analysis_fifo` to safely buffer and retrieve transactions from multiple sources (e.g., master monitor and slave monitor).
3. **Data Verification**: Writing custom comparison logic to verify that read data matches expected write data.
4. **Error Reporting**: Using UVM reporting macros (``uvm_error`, ``uvm_info`, etc.) inside the scoreboard to flag mismatches.

## 🗂️ File Structure

- `README_PHASE3.md`: This file.
- `axi_scoreboard.sv`: Hands-on practice file with `// TODO` blocks.
- `axi_scoreboard_solution.sv`: The complete reference solution for `axi_scoreboard.sv`.

## 📚 Theory Reference

Before starting the practice, read:
- `docs/concepts/05_scoreboard_basics.md`
- `docs/concepts/06_tlm_fifos.md`

## 📝 Checkpoints

After completing the hands-on coding, answer the conceptual questions in:
- `docs/checkpoints/checkpoint_07.md`

Then, check your answers against:
- `docs/checkpoints/checkpoint_07_SOLUTIONS.md`

## 🚀 Getting Started

1. Open `axi_scoreboard.sv`.
2. Complete all `// TODO` blocks using your knowledge of TLM FIFOs and `uvm_scoreboard`.
3. If you get stuck, peek at `axi_scoreboard_solution.sv`.
4. Run through `checkpoint_07.md` to solidify your understanding.
