# UVM Learning Journey - AXI Protocol Focus

## 📚 Learning Structure

This directory contains my UVM learning materials focused on:
- **Phase 0:** SystemVerilog Foundations (OOP, Data Structures, SVA, Coverage)
- **Phase 1:** Sequence-Sequencer-Driver architecture
- **Phase 2:** Multi-driver coordination and Virtual Sequences
- **Future:** Full AXI Protocol implementation and Industrial SoC-level verification techniques

## 🗂️ Directory Structure

```text
uvm_vs/
├── README.md                          # This file
├── docs/
│   ├── learning_log.md               # Daily progress tracking
│   ├── concepts/
│   │   ├── 00a_sv_oops.md
│   │   ├── 00b_sv_data_structures.md
│   │   ├── 00c_sv_copy_clone.md
│   │   ├── 00d_sv_assertions_coverage.md
│   │   ├── 01_sequence_basics.md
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
├── phase0_systemverilog/             # Foundation Concepts Practice
│   ├── README_PHASE0.md
│   ├── sv_oops.sv
│   ├── sv_data_structures.sv
│   ├── sv_copy_clone.sv
│   ├── sv_assertions.sv
│   └── sv_coverage.sv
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

**Goal:** Establish a strong understanding of SV Object-Oriented Programming and Verification features before advancing to UVM components.

**Tasks:**
- [ ] Complete `sv_oops.sv`
- [ ] Complete `sv_data_structures.sv`
- [ ] Complete `sv_copy_clone.sv`
- [ ] Complete `sv_assertions.sv`
- [ ] Complete `sv_coverage.sv`
- [ ] Answer Checkpoint 07 & 08

## 📝 Learning Log

Track your progress in `docs/learning_log.md`

## 🔗 References

- UVM Cookbook: 6_UVM_Cookbook.pdf
- Mentor: GitHub Copilot (Claude Sonnet 4.5)
