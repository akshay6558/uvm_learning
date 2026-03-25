# Phase 0: SystemVerilog Fundamentals

## 📚 Overview

Welcome to **Phase 0**! Before diving into the Universal Verification Methodology (UVM) and testing complex protocols like AXI, it's essential to have a solid understanding of the underlying language: SystemVerilog.

This phase is designed to take you from a beginner to an advanced level in SystemVerilog, covering the core topics required to write effective and powerful testbenches.

## 🎯 Goals

By the end of this phase, you should be able to:
- Understand Object-Oriented Programming (OOP) concepts in SystemVerilog.
- Utilize SystemVerilog's powerful data structures.
- Master the difference between shallow copy, deep copy, and cloning.
- Write effective SystemVerilog Assertions (SVA) to check temporal behaviors.
- Implement Functional Coverage to measure test completeness.

## 🗂️ Topics Covered

1.  **OOP Basics (`docs/concepts/02_sv_oop_basics.md`)**
    - Classes, Objects, and Handles.
    - Inheritance and Polymorphism.
    - Encapsulation.
2.  **Data Structures (`docs/concepts/03_sv_data_structures.md`)**
    - Queues.
    - Dynamic Arrays.
    - Associative Arrays.
3.  **Copy and Clone (`docs/concepts/04_sv_copy_clone.md`)**
    - Assignment vs. Shallow Copy.
    - Deep Copy.
    - The `clone()` method pattern.
4.  **SystemVerilog Assertions (`docs/concepts/05_sv_assertions.md`)**
    - Immediate vs. Concurrent Assertions.
    - Sequences and Properties.
5.  **Functional Coverage (`docs/concepts/06_sv_coverage.md`)**
    - Covergroups and Coverpoints.
    - Bins (implicit, explicit, ignore, illegal).
    - Cross coverage.

## 📝 Practice Files

This directory contains practice files designed to reinforce your learning. Each file has a set of `// TODO` items for you to complete.

-   `sv_oop_practice.sv`: Practice basic OOP and data structures.
-   `sv_assertion_coverage.sv`: Practice writing assertions and covergroups.

*Note: Complete solutions are provided in the `*_solution.sv` files for your reference.*

## ✅ Checkpoints

After completing the readings and practice files, test your knowledge with the checkpoints:
-   `docs/checkpoints/checkpoint_07.md`: Covers OOP, Data Structures, and Copy/Clone.
-   `docs/checkpoints/checkpoint_08.md`: Covers Assertions and Coverage.
