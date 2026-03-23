# UVM Learning Journey - AXI Protocol Focus

## 📚 Learning Structure

This directory contains my UVM learning materials focused on:
- SystemVerilog fundamentals (OOPs, Data structures, Copy vs Clone, Assertions, Coverage)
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
│   │   ├── 00_sv_oops.md                 # OOPs basics
│   │   ├── 00_sv_data_structures.md      # Data structures
│   │   ├── 00_sv_copy_clone.md           # Shallow copy, deep copy, clone
│   │   ├── 00_sv_assertions_coverage.md  # Assertions and coverage
│   │   ├── 01_sequence_basics.md
│   │   ├── 02_sequencer_architecture.md
│   │   ├── 03_driver_implementation.md
│   │   ├── 04_response_handling.md
│   │   ├── 05_config_db.md               # uvm_config_db mechanisms
│   │   ├── 06_agent_architecture.md      # Monitor, Driver, Sequencer architecture
│   │   └── 07_sequencer_hierarchy.md     # sequencer, m_sequencer, p_sequencer
│   └── checkpoints/
│       ├── checkpoint_00_sv.md       # Phase 0: SystemVerilog Fundamentals
│       ├── checkpoint_01.md          # Phase 1: Sequence Flow
│       ├── checkpoint_02.md          # Phase 1: Randomization
│       ├── checkpoint_03.md          # Phase 1: Response Handling
│       ├── checkpoint_04.md          # Phase 2: Read & Mixed Sequences
│       ├── checkpoint_05.md          # Phase 2: Slave Components
│       └── checkpoint_06.md          # Phase 2: Virtual Sequences
├── phase0_sv_fundamentals/           # SV basics practice files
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

## 🎯 Current Phase: Phase 0 - SystemVerilog Fundamentals

**Goal:** Master the basic concepts of SystemVerilog including OOPs, data structures, object copying, assertions, and coverage before moving on to UVM constructs.

**Tasks:**
- [ ] Complete OOP practice in oops_practice.sv
- [ ] Complete Copy/Clone practice in copy_clone_practice.sv
- [ ] Answer Checkpoint Questions for Phase 0

---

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
