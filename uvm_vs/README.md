# UVM Learning Journey - AXI Protocol Focus

## 📚 Learning Structure

This directory contains my UVM learning materials focused on:
- Sequence-Sequencer-Driver architecture
- Multi-driver coordination
- AXI Protocol implementation
- Industrial SoC-level verification techniques

## 🗂️ Directory Structure

```
uvm_vs/
├── README.md                          # This file
├── docs/
│   ├── learning_log.md               # Daily progress tracking
│   ├── concepts/
│   │   ├── 01_sequence_basics.md
│   │   ├── 02_sv_oop_basics.md       # Phase 3: OOP
│   │   ├── 03_sv_data_structures.md  # Phase 3: Data Structures
│   │   ├── 04_sv_copy_clone.md       # Phase 3: Copy & Clone
│   │   └── 05_sv_assertions_coverage.md # Phase 3: SVA & Coverage
│   └── checkpoints/
│       ├── checkpoint_01.md          # Phase 1: Sequence Flow
│       ├── checkpoint_02.md          # Phase 1: Randomization
│       ├── checkpoint_03.md          # Phase 1: Response Handling
│       ├── checkpoint_04.md          # Phase 2: Read & Mixed Sequences
│       ├── checkpoint_05.md          # Phase 2: Slave Components
│       ├── checkpoint_06.md          # Phase 2: Virtual Sequences
│       ├── checkpoint_07.md          # Phase 3: OOP & Data Structures
│       └── checkpoint_08.md          # Phase 3: Copy/Clone, Assertions, Coverage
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
├── phase3_sv_fundamentals/
│   ├── README_PHASE3.md              # Phase 3 overview
│   ├── sv_oop_practice.sv            # TODO OOP
│   ├── sv_oop_practice_solution.sv
│   ├── sv_data_structures.sv         # TODO Data Structures
│   ├── sv_data_structures_solution.sv
│   ├── sv_copy_clone.sv              # TODO Copy/Clone
│   ├── sv_copy_clone_solution.sv
│   ├── sv_assertions_cov.sv          # TODO Assertions/Coverage
│   └── sv_assertions_cov_solution.sv
└── testbench/
    ├── axi_if.sv
    ├── axi_test.sv
    └── top.sv
```

## 🎯 Current Phase: Phase 3 - SystemVerilog Fundamentals

**Goal:** Master core SystemVerilog OOP, data structures, copy/clone, assertions, and coverage.

**Tasks:**
- [ ] Read concepts `02_sv_oop_basics.md` to `05_sv_assertions_coverage.md`
- [ ] Complete `sv_oop_practice.sv`
- [ ] Complete `sv_data_structures.sv`
- [ ] Complete `sv_copy_clone.sv`
- [ ] Complete `sv_assertions_cov.sv`
- [ ] Answer Checkpoints 07 & 08

## 🏁 Previous Phases
- Phase 1 - Foundation
- Phase 2 - Advanced

## 📝 Learning Log

Track your progress in `docs/learning_log.md`

## 🔗 References

- UVM Cookbook: 6_UVM_Cookbook.pdf
- Mentor: GitHub Copilot (Claude Sonnet 4.5)
