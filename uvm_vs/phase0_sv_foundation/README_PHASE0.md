# Phase 0: SystemVerilog Foundation

## 🎯 Learning Objectives

This phase is designed to build a strong foundation in SystemVerilog, which is crucial before diving deep into UVM. You will learn:

1.  **Object-Oriented Programming (OOP) in SystemVerilog:** Classes, inheritance, polymorphism, and the differences between copy (shallow/deep) and clone.
2.  **Data Structures:** Queues, dynamic arrays, associative arrays, and their typical use cases in testbenches.
3.  **Assertions & Coverage:** Writing concurrent assertions (SVA) and defining covergroups for functional coverage.
4.  **UVM Component Overview:** An introduction to the UVM hierarchy and components (`uvm_config_db`, monitors, agents, drivers, sequencers, virtual sequences, and the distinction between `m_sequencer` and `p_sequencer`).

## 🗂️ File Structure

*   `sv_oops.sv` / `sv_oops_SOLUTIONS.sv`: Practice file and solutions for OOP concepts, copy, and clone methods.
*   `sv_data_structures.sv` / `sv_data_structures_SOLUTIONS.sv`: Practice file and solutions for various SystemVerilog data structures.
*   `sv_assertions.sv` / `sv_assertions_SOLUTIONS.sv`: Practice file and solutions for assertions and covergroups.
*   Relevant documentation can be found in `uvm_vs/docs/concepts/` (files `05_sv_oops.md`, `06_sv_data_structures.md`, `07_sv_assertions_coverage.md`, `08_uvm_components_overview.md`).

## 🚀 How to Use

1.  Start by reading the corresponding documentation in the `docs/concepts/` folder.
2.  Open the practice files (`.sv` files without the `_SOLUTIONS` suffix) and fill in the code under the `// TODO` comments.
3.  Compare your implementation against the `_SOLUTIONS.sv` files.
4.  Complete the checkpoints in the `docs/checkpoints/` folder to test your understanding.
