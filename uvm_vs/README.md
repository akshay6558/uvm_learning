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
│   │   ├── 02_sv_oop_basics.md       # Phase 0: SystemVerilog OOP
│   │   └── 03_sv_data_structures.md  # Phase 0: SystemVerilog Data Structures
│   └── checkpoints/
│       ├── checkpoint_01.md          # Phase 1: Sequence Flow
│       ├── checkpoint_02.md          # Phase 1: Randomization
│       ├── checkpoint_03.md          # Phase 1: Response Handling
│       ├── checkpoint_04.md          # Phase 2: Read & Mixed Sequences
│       ├── checkpoint_05.md          # Phase 2: Slave Components
│       ├── checkpoint_06.md          # Phase 2: Virtual Sequences
│       └── checkpoint_07.md          # Phase 0: SV Basics Checkpoint
├── phase0_sv_basics/                 # Phase 0: SV Foundations (Before UVM)
│   ├── sv_oop_practice.sv            # TODO: OOP
│   ├── sv_oop_solution.sv            # Solutions
│   ├── sv_data_structures_practice.sv# TODO: Data Structures
│   └── sv_data_structures_solution.sv# Solutions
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

## 🎯 Current Phase: Phase 0 - SystemVerilog Basics

**Goal:** Build a strong foundation in OOP and Data Structures before tackling UVM.

**Tasks:**
- [ ] Complete sv_oop_practice.sv
- [ ] Complete sv_data_structures_practice.sv
- [ ] Answer Checkpoint 7 Questions

---

## 🎯 Next Phase: Phase 1 - Foundation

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
