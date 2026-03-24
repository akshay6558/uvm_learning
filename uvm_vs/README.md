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
│   │   ├── 00a_sv_oop_basics.md      # Phase 0: SV OOP
│   │   ├── 00b_sv_data_structures.md # Phase 0: SV Data Structures
│   │   ├── 00c_sv_copy_clone.md      # Phase 0: SV Copy/Clone
│   │   ├── 00d_sv_assertions.md      # Phase 0: SV Assertions
│   │   ├── 00e_sv_coverage.md        # Phase 0: SV Coverage
│   │   ├── 01_sequence_basics.md
│   │   ├── 02_sequencer_architecture.md
│   │   ├── 03_driver_implementation.md
│   │   └── 04_response_handling.md
│   └── checkpoints/
│       ├── checkpoint_00.md          # Phase 0: SV Basics
│       ├── checkpoint_01.md          # Phase 1: Sequence Flow
│       ├── checkpoint_02.md          # Phase 1: Randomization
│       ├── checkpoint_03.md          # Phase 1: Response Handling
│       ├── checkpoint_04.md          # Phase 2: Read & Mixed Sequences
│       ├── checkpoint_05.md          # Phase 2: Slave Components
│       └── checkpoint_06.md          # Phase 2: Virtual Sequences
├── phase0_sv_basics/
│   ├── oop_practice.sv               # TODO
│   ├── oop_solution.sv
│   ├── ds_practice.sv                # TODO
│   ├── ds_solution.sv
│   ├── copy_clone_practice.sv        # TODO
│   ├── copy_clone_solution.sv
│   ├── assertions_practice.sv        # TODO
│   ├── assertions_solution.sv
│   ├── coverage_practice.sv          # TODO
│   └── coverage_solution.sv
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

**Goal:** Master the SystemVerilog fundamentals required for UVM and Verification.

**Topics:**
- Object-Oriented Programming (OOP)
- Data Structures (Queues, Arrays)
- Copying and Cloning (Shallow vs Deep)
- SystemVerilog Assertions (SVA)
- Functional Coverage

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
