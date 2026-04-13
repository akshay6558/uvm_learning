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
│   │   ├── 00a_sv_oop_data_structs.md
│   │   ├── 00b_sv_copy_clone_coverage.md
│   │   ├── 01_sequence_basics.md
│   │   ├── 02_sequencer_architecture.md
│   │   ├── 03_driver_implementation.md
│   │   ├── 04_response_handling.md
│   │   ├── 05_uvm_config_db_monitor.md
│   │   └── 06_uvm_sequencer_macros.md
│   └── checkpoints/
│       ├── checkpoint_00.md          # Phase 0: SystemVerilog Fundamentals
│       ├── checkpoint_01.md          # Phase 1: Sequence Flow
│       ├── checkpoint_02.md          # Phase 1: Randomization
│       ├── checkpoint_03.md          # Phase 1: Response Handling
│       ├── checkpoint_04.md          # Phase 2: Read & Mixed Sequences
│       ├── checkpoint_05.md          # Phase 2: Slave Components
│       ├── checkpoint_06.md          # Phase 2: Virtual Sequences
│       └── checkpoint_07.md          # Phase 3: UVM Components
├── phase0_sv_fundamentals/
│   ├── sv_oop_practice.sv            # Practice OOP concepts
│   ├── sv_data_structures.sv         # Practice Data Structures
│   ├── sv_copy_clone.sv              # Practice Copying and Cloning
│   └── sv_assertions_coverage.sv     # Practice SVA and Coverage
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
├── phase3_uvm_components/
│   ├── config_db_practice.sv         # Practice passing configurations
│   ├── monitor_agent_practice.sv     # Implement Monitor and Agent structure
│   └── sequencer_macros.sv           # Deep dive into m_sequencer and p_sequencer
└── testbench/
    ├── axi_if.sv
    ├── axi_test.sv
    └── top.sv
```

## 🎯 Current Phase: Phase 3 - UVM Components Deep Dive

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
