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
│   │   ├── 02_sequencer_architecture.md
│   │   ├── 03_driver_implementation.md
│   │   ├── 04_response_handling.md
│   │   ├── 05_sv_oop_basics.md
│   │   ├── 06_sv_data_structures_copy.md
│   │   └── 07_sv_assertions_coverage.md
│   └── checkpoints/
│       ├── checkpoint_01.md          # Phase 1: Sequence Flow
│       ├── checkpoint_02.md          # Phase 1: Randomization
│       ├── checkpoint_03.md          # Phase 1: Response Handling
│       ├── checkpoint_04.md          # Phase 2: Read & Mixed Sequences
│       ├── checkpoint_05.md          # Phase 2: Slave Components
│       ├── checkpoint_06.md          # Phase 2: Virtual Sequences
│       ├── checkpoint_07.md          # Phase 0: SV OOP & Data Structures
│       └── checkpoint_08.md          # Phase 0: Assertions & Coverage
├── phase0_sv_foundations/
│   ├── README_PHASE0.md
│   ├── sv_oop_practice.sv            # TODO 1-9
│   ├── sv_oop_practice_SOLUTIONS.sv
│   ├── sv_data_structures.sv         # TODO 1-10
│   ├── sv_data_structures_SOLUTIONS.sv
│   ├── sv_assertions.sv              # TODO 1-5
│   └── sv_assertions_SOLUTIONS.sv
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
└── testbench/
    ├── axi_if.sv
    ├── axi_test.sv
    └── top.sv
```

## 🎯 Current Phase: Phase 0 - SystemVerilog Foundations

**Goal:** Master SV OOP, Data Structures, Assertions and Coverage before diving deep into UVM.

**Tasks:**
- [ ] Complete sv_oop_practice.sv (TODO 1-9)
- [ ] Complete sv_data_structures.sv (TODO 1-10)
- [ ] Complete sv_assertions.sv (TODO 1-5)
- [ ] Read conceptual docs (05-07)
- [ ] Answer Checkpoint Questions (07-08)

## 🎯 Previous Phase: Phase 1 - Foundation

**Goal:** Generate and send single AXI Write transaction

**Tasks:**
- [ ] Complete axi_seq_item.sv (TODO 1-2)
- [ ] Complete axi_write_seq.sv (TODO 3-4)
- [ ] Complete axi_driver.sv (TODO 5-8)
- [ ] Answer Checkpoint Questions

## 📝 Learning Log

Track your progress in `docs/learning_log.md`

## 🔗 References

- UVM Cookbook: 6_UVM_Cookbook.pdf
- Mentor: GitHub Copilot (Claude Sonnet 4.5)
