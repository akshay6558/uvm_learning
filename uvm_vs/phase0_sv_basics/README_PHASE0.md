# Phase 0: SystemVerilog Basics

## 🎯 Learning Objectives

Before jumping straight into UVM, a strong foundation in SystemVerilog is required. By the end of Phase 0, you will:
1. Master Object-Oriented Programming (OOP) in SystemVerilog (classes, inheritance, polymorphism, copy/clone).
2. Understand advanced Data Structures (queues, dynamic arrays, associative arrays).
3. Gain exposure to SystemVerilog Assertions (SVA).
4. Learn functional coverage concepts.

---

## 📁 Phase 0 File Structure

```
phase0_sv_basics/
├── README_PHASE0.md                         # This file
│
├── SystemVerilog OOP:
│   ├── sv_oop_practice.sv                   # TODO: OOP practice exercises
│   └── sv_oop_solution.sv                   # Solutions for OOP practice
│
└── SystemVerilog Data Structures:
    ├── sv_data_structures_practice.sv       # TODO: Data structures exercises
    └── sv_data_structures_solution.sv       # Solutions for data structures
```

---

## 🎓 Learning Path

### **Step 1: SystemVerilog OOP**
- Complete `sv_oop_practice.sv`
- Understand class instantiation, inheritance, and polymorphism.
- Master copy (shallow/deep) and clone techniques.

### **Step 2: SystemVerilog Data Structures**
- Complete `sv_data_structures_practice.sv`
- Learn how to use and manipulate queues and dynamic arrays.
- Understand associative arrays for memory modeling.

### **Step 3: Concepts Review**
- Read `../docs/concepts/02_sv_oop_basics.md`
- Read `../docs/concepts/03_sv_data_structures.md`

### **Step 4: Checkpoint Validation**
- Complete Checkpoint 7: `../docs/checkpoints/checkpoint_07.md`

---

## 🔑 Key Concepts Visualization

### Object-Oriented Memory Map

```mermaid
graph TD
    A[Handle / Reference] -->|Points to| B(Object in Memory)
    B --> C{Properties}
    B --> D{Methods}
    style A fill:#f9f,stroke:#333,stroke-width:2px
    style B fill:#bbf,stroke:#333,stroke-width:2px
```

### OOP Concepts Tree
```mermaid
mindmap
  root((SystemVerilog OOP))
    Classes
      Properties
      Methods
      Constructors new
    Inheritance
      Extends
      super
    Polymorphism
      Virtual methods
      Base handles pointing to derived objects
    Copy/Clone
      Shallow Copy
      Deep Copy
```

---

## 📝 TODO Checklist

### Phase 0A: OOP Basics
- [ ] Complete TODOs in `sv_oop_practice.sv`
- [ ] Understand shallow vs deep copy
- [ ] Check answers against `sv_oop_solution.sv`

### Phase 0B: Data Structures
- [ ] Complete TODOs in `sv_data_structures_practice.sv`
- [ ] Check answers against `sv_data_structures_solution.sv`

### Phase 0C: Knowledge Check
- [ ] **Complete Checkpoint 7** - `../docs/checkpoints/checkpoint_07.md`

---

**Ready? Open `sv_oop_practice.sv` and let's begin! 🚀**
