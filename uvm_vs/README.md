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
│   │   ├── 02_sv_oop_and_data_structures.md
│   │   ├── 03_sv_assertions_and_coverage.md
│   │   ├── 02_sequencer_architecture.md
│   │   ├── 03_driver_implementation.md
│   │   └── 04_response_handling.md
│   └── checkpoints/
│       ├── checkpoint_01.md          # Phase 1: Sequence Flow
│       ├── checkpoint_02.md          # Phase 1: Randomization
│       ├── checkpoint_03.md          # Phase 1: Response Handling
│       ├── checkpoint_04.md          # Phase 2: Read & Mixed Sequences
│       ├── checkpoint_05.md          # Phase 2: Slave Components
│       ├── checkpoint_06.md          # Phase 2: Virtual Sequences
│       ├── checkpoint_07.md          # Phase 0: OOP & Data Structures
│       └── checkpoint_08.md          # Phase 0: SVA & Coverage
├── phase0_systemverilog_foundation/
│   ├── sv_oop_concepts.sv            # TODOs
│   ├── sv_data_structures.sv         # TODOs
│   └── sv_assertions_coverage.sv     # TODOs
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

## 🎯 Current Phase: Phase 0 - SystemVerilog Foundation

**Goal:** Master foundational SystemVerilog concepts before diving into UVM.

**Tasks:**
- [ ] Complete sv_oop_concepts.sv
- [ ] Complete sv_data_structures.sv
- [ ] Complete sv_assertions_coverage.sv
- [ ] Read concepts in docs/concepts/02 and 03
- [ ] Answer Phase 0 Checkpoints (07 and 08)

## 📝 Learning Log

Track your progress in `docs/learning_log.md`

## 🔗 References

- UVM Cookbook: 6_UVM_Cookbook.pdf
- Mentor: GitHub Copilot (Claude Sonnet 4.5)
