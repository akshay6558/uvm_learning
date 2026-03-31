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
│   │   ├── 02_sv_oop_data_structures.md
│   │   ├── 03_sv_copy_clone.md
│   │   ├── 04_sv_assertions_coverage.md
│   │   ├── 05_uvm_config_db.md
│   │   ├── 06_uvm_sequencers_agents.md
│   └── checkpoints/
│       ├── checkpoint_01.md          # Phase 1: Sequence Flow
│       ├── checkpoint_02.md          # Phase 1: Randomization
│       ├── checkpoint_03.md          # Phase 1: Response Handling
│       ├── checkpoint_04.md          # Phase 2: Read & Mixed Sequences
│       ├── checkpoint_05.md          # Phase 2: Slave Components
│       ├── checkpoint_06.md          # Phase 2: Virtual Sequences
│       ├── checkpoint_07.md          # Phase 0: SV Fundamentals
│       └── checkpoint_08.md          # Phase 3: UVM Advanced
├── phase0_sv_fundamentals/
│   ├── practice/
│   │   ├── sv_oop_practice.sv
│   │   └── sv_coverage_practice.sv
│   └── solutions/
│       ├── sv_oop_solution.sv
│       └── sv_coverage_solution.sv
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
├── phase3_uvm_advanced_concepts/
│   ├── practice/
│   │   ├── config_db_practice.sv
│   │   └── p_sequencer_practice.sv
│   └── solutions/
│       ├── config_db_solution.sv
│       └── p_sequencer_solution.sv
└── testbench/
    ├── axi_if.sv
    ├── axi_test.sv
    └── top.sv
```

## 🎯 Current Phase: Phase 0 - SV Fundamentals & Phase 3 - UVM Advanced

**Goal:** Master SystemVerilog fundamentals and advanced UVM components

**Tasks:**
- [ ] Complete sv_oop_practice.sv
- [ ] Complete sv_coverage_practice.sv
- [ ] Complete config_db_practice.sv
- [ ] Complete p_sequencer_practice.sv
- [ ] Answer Checkpoint 07 and 08 Questions

## 📝 Learning Log

Track your progress in `docs/learning_log.md`

## 🔗 References

- UVM Cookbook: 6_UVM_Cookbook.pdf
- Mentor: GitHub Copilot (Claude Sonnet 4.5)
