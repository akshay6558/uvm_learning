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
│   │   ├── 05_monitor_implementation.md  # Phase 3: Monitor Theory
│   │   └── 06_scoreboard_design.md       # Phase 3: Scoreboard Theory
│   └── checkpoints/
│       ├── checkpoint_01.md          # Phase 1: Sequence Flow
│       ├── checkpoint_02.md          # Phase 1: Randomization
│       ├── checkpoint_03.md          # Phase 1: Response Handling
│       ├── checkpoint_04.md          # Phase 2: Read & Mixed Sequences
│       ├── checkpoint_05.md          # Phase 2: Slave Components
│       ├── checkpoint_06.md          # Phase 2: Virtual Sequences
│       ├── checkpoint_07.md          # Phase 3: AXI Monitor
│       └── checkpoint_08.md          # Phase 3: UVM Scoreboard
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
├── phase3_verification/
│   ├── axi_monitor.sv                # TODO 1-4
│   ├── axi_monitor_solution.sv
│   ├── axi_scoreboard.sv             # TODO 5-8
│   └── axi_scoreboard_solution.sv
└── testbench/
    ├── axi_if.sv
    ├── axi_test.sv
    └── top.sv
```

## 🎯 Current Phase: Phase 3 - Verification Components

**Goal:** Understand passive vs active agents, build AXI monitor, and create UVM scoreboard

**Tasks:**
- [ ] Complete axi_monitor.sv (TODO 1-4)
- [ ] Answer Checkpoint 7 Questions
- [ ] Complete axi_scoreboard.sv (TODO 5-8)
- [ ] Answer Checkpoint 8 Questions

## 📝 Learning Log

Track your progress in `docs/learning_log.md`

## 🔗 References

- UVM Cookbook: 6_UVM_Cookbook.pdf
- Mentor: GitHub Copilot (Claude Sonnet 4.5)
