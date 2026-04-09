# Phase 0: SystemVerilog Foundation

## 🎯 Phase Goals

This phase is designed for beginners to intermediate learners, focusing on the core SystemVerilog concepts that are critical for understanding and building UVM testbenches. Before diving into UVM components like agents, drivers, and sequencers, a strong grasp of SystemVerilog Object-Oriented Programming (OOP) and advanced constructs is required.

## 📚 Topics Covered

1. **Object-Oriented Programming (OOP) Basics:**
   - Classes, Objects, and Handles.
   - Constructors (`new()`).
   - Inheritance and Polymorphism.
   - Virtual Methods and Casting (`$cast`).

2. **Data Structures:**
   - Dynamic Arrays.
   - Queues.
   - Associative Arrays.

3. **Copy and Clone Operations:**
   - Shallow Copy vs. Deep Copy.
   - The `clone()` pattern (crucial for UVM sequence items).

4. **Assertions and Coverage:**
   - Concurrent and Immediate Assertions.
   - Functional Coverage (Covergroups, Coverpoints, Bins).

## 🗂️ Directory Structure

This phase's contents are integrated with the broader workspace:

- **Theoretical Concepts (with visual aids):**
  - `docs/concepts/00_sv_oop_basics.md`
  - `docs/concepts/00_sv_data_structures.md`
  - `docs/concepts/00_sv_copy_clone.md`
  - `docs/concepts/00_sv_assertions_coverage.md`

- **Hands-on Practice (in this folder):**
  - `sv_oop_practice.sv` (TODO file for practice)
  - `sv_oop_practice_SOLUTIONS.sv` (Reference solution)
  - `sv_data_struct_practice.sv` (TODO file for practice)
  - `sv_data_struct_practice_SOLUTIONS.sv` (Reference solution)

- **Checkpoints (Self-Assessment):**
  - `docs/checkpoints/checkpoint_00.md`
  - `docs/checkpoints/checkpoint_00_SOLUTIONS.md`

## 🛠️ Instructions

1. Start by reading the theoretical concepts in `docs/concepts/`. Take time to understand the Mermaid flowcharts and memory maps to build visual intuition.
2. Complete the hands-on practice files (`sv_*_practice.sv`) in this directory. Fill in the code where indicated by `// TODO`.
3. Compare your code against the `_SOLUTIONS.sv` files.
4. Finally, test your knowledge with `checkpoint_00.md` and check your answers.
