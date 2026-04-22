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
│   ├── concepts/                     # Theory & Mermaid Visualizations
│   │   ├── 00a_sv_oop.md
│   │   ├── 00b_sv_data_structures.md
│   │   ├── 00c_sv_assertions_coverage.md
│   │   ├── 01_sequence_basics.md
│   │   ├── 02_sequencer_architecture.md
│   │   ├── 03_driver_implementation.md
│   │   ├── 04_response_handling.md
│   │   ├── 05_uvm_config_db.md
│   │   ├── 06_uvm_monitors_agents.md
│   │   └── 07_m_seq_vs_p_seq.md
│   └── checkpoints/
│       ├── checkpoint_01.md to 06.md # Phases 1 & 2
│       ├── checkpoint_07.md          # Phase 0: SV Foundations
│       └── checkpoint_08.md          # Phase 3: UVM Components
├── phase0_systemverilog/             # Pre-requisite SV knowledge
│   ├── sv_oop.sv
│   ├── sv_data_structures.sv
│   ├── sv_copy_clone.sv
│   └── sv_assertions_coverage.sv
├── phase1_foundation/                # Sequence/Driver flow
│   ├── axi_seq_item.sv               # TODO 1-2
│   ├── axi_write_seq.sv              # TODO 3-4
│   └── axi_driver.sv                 # TODO 5-8
├── phase2_advanced/                  # Multi-agent & Virtual Sequences
│   ├── axi_read_seq.sv
│   ├── axi_mixed_seq.sv
│   └── axi_virtual_seq.sv
├── phase3_uvm_components/            # Architecture & Config
│   ├── config_db_practice.sv
│   ├── axi_monitor.sv
│   ├── axi_agent.sv
│   └── m_seq_p_seq_practice.sv
└── testbench/
    ├── axi_if.sv
    ├── axi_test.sv
    └── top.sv
```

## 🎯 Current Phase: Expanding Phase 0 & Phase 3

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
