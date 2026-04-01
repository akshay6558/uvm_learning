# UVM Learning Journey - AXI Protocol Focus

## 📚 Learning Structure

This directory contains my UVM learning materials focused on:
- Sequence-Sequencer-Driver architecture
- Multi-driver coordination
- AXI Protocol implementation
- Industrial SoC-level verification techniques
- SystemVerilog core concepts (OOP, Coverage, Assertions)

## 🗂️ Directory Structure

```
uvm_vs/
├── README.md                          # This file
├── docs/
│   ├── learning_log.md               # Daily progress tracking
│   ├── concepts/
│   │   ├── 01_sequence_basics.md
│   │   ├── 02_sv_oop_basics.md
│   │   ├── 03_sv_data_structures.md
│   │   ├── 04_sv_copy_clone.md
│   │   └── 05_sv_assertions_coverage.md
│   └── checkpoints/
│       ├── checkpoint_01.md          # Phase 1: Sequence Flow
│       ├── checkpoint_02.md          # Phase 1: Randomization
│       ├── checkpoint_03.md          # Phase 1: Response Handling
│       ├── checkpoint_04.md          # Phase 2: Read & Mixed Sequences
│       ├── checkpoint_05.md          # Phase 2: Slave Components
│       ├── checkpoint_06.md          # Phase 2: Virtual Sequences
│       ├── checkpoint_07.md          # Phase 3: OOP & Data Structures
│       └── checkpoint_08.md          # Phase 3: Copy/Clone, SVA & Coverage
├── phase1_foundation/
│   ├── axi_seq_item.sv               # TODO 1-2
│   ├── axi_write_seq.sv              # TODO 3-4
│   ├── axi_driver.sv                 # TODO 5-8
│   ├── axi_sequencer.sv
│   ├── axi_monitor.sv
│   └── axi_agent.sv
├── phase2_advanced/
│   ├── axi_read_seq.sv
│   ├── axi_mixed_seq.sv
│   └── axi_virtual_seq.sv
├── phase3_sv_basics/                 # SV OOP and Fundamentals
│   ├── sv_oop_practice.sv
│   ├── sv_data_structures_practice.sv
│   └── sv_copy_clone_practice.sv
└── testbench/
    ├── axi_if.sv
    ├── axi_test.sv
    └── top.sv
```

## 🎯 Current Phase: Phase 3 - SystemVerilog Basics

**Goal:** Master the SystemVerilog fundamentals (OOP, Data Structures, Copy/Clone, SVA, Coverage) necessary for advanced UVM concepts.

**Tasks:**
- [ ] Review Concepts `02_sv_oop_basics.md` to `05_sv_assertions_coverage.md`
- [ ] Complete practice files in `phase3_sv_basics/`
- [ ] Answer Checkpoints 7 and 8

## 📝 Learning Log

Track your progress in `docs/learning_log.md`

## 🔗 References

- UVM Cookbook: 6_UVM_Cookbook.pdf
- Mentor: GitHub Copilot (Claude Sonnet 4.5)
