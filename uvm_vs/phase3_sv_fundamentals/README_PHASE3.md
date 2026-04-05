# Phase 3: SystemVerilog Fundamentals

## 🎯 Learning Objectives

This phase is dedicated to mastering the core SystemVerilog concepts that form the bedrock of UVM (Universal Verification Methodology). Before diving deeper into complex UVM testbenches, it is crucial to have a rock-solid understanding of:

1.  **Object-Oriented Programming (OOP) in SV:** Classes, inheritance, polymorphism, and encapsulation.
2.  **Data Structures:** Queues, dynamic arrays, associative arrays, and their built-in methods.
3.  **Object Copying & Cloning:** The difference between handle assignment, shallow copy, deep copy, and the UVM standard `clone()` methodology.
4.  **SystemVerilog Assertions (SVA):** Immediate and concurrent assertions for property checking.
5.  **Functional Coverage:** Covergroups, coverpoints, crosses, and bins to measure verification progress.

## 🗂️ Phase Structure

### 📖 Concept Documentation (in `docs/concepts/`)
*   `05_sv_oop_fundamentals.md`: Core OOP concepts visualized.
*   `06_sv_data_structures.md`: Arrays and queues with visual memory maps.
*   `07_sv_copy_clone.md`: Deep dive into object copying vs. cloning.
*   `08_sv_assertions_coverage.md`: SVA and coverage techniques.

### 📝 Hands-on Practice (in this directory)
*   `sv_oop_practice.sv`: Practice inheritance and polymorphism (`// TODO` exercises).
*   `sv_copy_clone_practice.sv`: Implement deep copy methods and `do_copy` equivalents.
*   `sv_assertions_coverage_practice.sv`: Write assertions and covergroups for an AXI-like interface.

*(Solutions for all practice files are provided with the `_SOLUTIONS.sv` suffix)*

### ✅ Checkpoints (in `docs/checkpoints/`)
*   `checkpoint_07.md`: Quiz on OOP and Data Structures.
*   `checkpoint_08.md`: Quiz on Copy/Clone, Assertions, and Coverage.

## 🚀 Getting Started
Start by reading the concept documentation sequentially, then attempt the hands-on practice files. Once completed, compare your work against the `_SOLUTIONS` files and take the checkpoint quizzes to validate your understanding.
