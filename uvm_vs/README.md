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
│   ├── presentations/                # Presentation slides for visual learning
│   │   ├── 01_sv_foundation_slides.md
│   │   └── 02_uvm_architecture_slides.md
│   ├── concepts/
│   │   ├── 01_sequence_basics.md
│   │   ├── 02_sv_oop_basics.md
│   │   ├── 03_sv_data_structures.md
│   │   ├── 04_sv_copy_clone.md
│   │   ├── 05_sv_assertions_coverage.md
│   │   ├── 06_uvm_config_db.md
│   │   ├── 07_uvm_components_agents.md
│   │   └── 08_uvm_m_vs_p_sequencer.md
│   └── checkpoints/
│       ├── checkpoint_01.md          # Phase 1: Sequence Flow
│       ├── checkpoint_02.md          # Phase 1: Randomization
│       ├── checkpoint_03.md          # Phase 1: Response Handling
│       ├── checkpoint_04.md          # Phase 2: Read & Mixed Sequences
│       ├── checkpoint_05.md          # Phase 2: Slave Components
│       ├── checkpoint_06.md          # Phase 2: Virtual Sequences
│       ├── checkpoint_07.md          # Phase 0: SystemVerilog OOP
│       ├── checkpoint_08.md          # Phase 0: SystemVerilog Data Structures & Coverage
│       ├── checkpoint_09.md          # Phase 3: UVM Architecture
│       └── checkpoint_10.md          # Phase 3: Sequencers
├── phase0_sv_foundation/
│   ├── README_PHASE0.md
│   ├── sv_oop_practice.sv
│   └── sv_copy_clone.sv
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
├── phase3_uvm_architecture/
│   ├── README_PHASE3.md
│   ├── config_db_practice.sv
│   └── p_sequencer_practice.sv
└── testbench/
    ├── axi_if.sv
    ├── axi_test.sv
    └── top.sv
```

## 🎯 Current Phase: Phase 1 - Foundation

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
