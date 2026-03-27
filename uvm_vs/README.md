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
│   │   └── 04_response_handling.md
│   └── checkpoints/
│       ├── checkpoint_01.md          # Phase 1: Sequence Flow
│       ├── checkpoint_02.md          # Phase 1: Randomization
│       ├── checkpoint_03.md          # Phase 1: Response Handling
│       ├── checkpoint_04.md          # Phase 2: Read & Mixed Sequences
│       ├── checkpoint_05.md          # Phase 2: Slave Components
│       └── checkpoint_06.md          # Phase 2: Virtual Sequences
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
├── phase3_sv_oop/
│   ├── README_PHASE3.md
│   ├── practice_oop_basics.sv
│   ├── practice_oop_basics_solution.sv
│   ├── practice_copy_clone.sv
│   ├── practice_copy_clone_solution.sv
│   ├── practice_data_structures.sv
│   └── practice_data_structures_solution.sv
└── testbench/
    ├── axi_if.sv
    ├── axi_test.sv
    └── top.sv
```

## 🎯 Current Phase: Phase 3 - SystemVerilog OOP & Data Structures

**Goal:** Master SystemVerilog Object-Oriented Programming (OOP) fundamentals, Copy/Clone semantics, and advanced Data Structures for verification.

**Tasks:**
- [ ] Complete practice_oop_basics.sv
- [ ] Complete practice_copy_clone.sv
- [ ] Complete practice_data_structures.sv
- [ ] Answer Checkpoint 07 & 08 Questions

## 🎯 Previous Phases

### Phase 2 - Advanced Multi-Agent
**Goal:** Master multiple sequences and multi-agent coordination

### Phase 1 - Foundation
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
