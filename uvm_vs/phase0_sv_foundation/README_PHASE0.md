# Phase 0: SystemVerilog Foundation

## 🎯 Learning Objectives

This phase is designed to build a strong foundation in SystemVerilog before diving into the Universal Verification Methodology (UVM). A solid grasp of Object-Oriented Programming (OOP) and SystemVerilog data structures is essential for understanding UVM components and transactions.

### Key Topics:
1.  **SystemVerilog OOP Basics:** Classes, objects, inheritance, polymorphism, and encapsulation.
2.  **Data Structures:** Arrays (dynamic, associative, queues) and their operations.
3.  **Copy vs. Clone (Deep vs. Shallow Copy):** Understanding how objects are duplicated in memory, which is critical for UVM transactions.
4.  **Assertions and Coverage:** Writing basic concurrent and immediate assertions, and functional coverage models to measure verification progress.

## 🗂️ File Structure

```
phase0_sv_foundation/
├── README_PHASE0.md                  # This file
├── sv_oop_practice.sv                # TODO practice file for OOP concepts
├── sv_oop_practice_SOLUTIONS.sv      # Solutions for OOP practice
├── sv_copy_clone.sv                  # TODO practice file for Copy/Clone mechanics
└── sv_copy_clone_SOLUTIONS.sv        # Solutions for Copy/Clone mechanics
```

## 🧠 Conceptual Visualizations

### OOP Class Hierarchy Example

```mermaid
classDiagram
    class BaseTransaction {
        +int addr
        +int data
        +display()
        +virtual clone()
    }
    class ExtendedTransaction {
        +int burst_len
        +display()
        +virtual clone()
    }
    BaseTransaction <|-- ExtendedTransaction
```

### Deep Copy vs Shallow Copy

```mermaid
flowchart TD
    subgraph Original Object
        A[Transaction A] -->|Handle| B(Data Array)
    end

    subgraph Shallow Copy
        C[Transaction B] -->|Shared Handle| B
    end

    subgraph Deep Copy
        D[Transaction C] -->|New Handle| E(Data Array Copy)
    end
```

## 📝 Next Steps
- Complete the TODOs in `sv_oop_practice.sv` and `sv_copy_clone.sv`.
- Check answers against the `_SOLUTIONS` files.
- Complete Checkpoints 07 and 08 in the `docs/checkpoints/` directory.
