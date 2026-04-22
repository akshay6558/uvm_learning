# Phase 3: Scoreboards, Analysis Ports, and TLM FIFOs

## 🎯 Phase Overview
This phase introduces the **UVM Scoreboard**, **Monitors**, and **TLM (Transaction Level Modeling) Analysis Ports**. These components are responsible for gathering transactions observed on the bus and performing data integrity and functional correctness checks.

## 🔑 Key Learning Objectives
1. Understand **TLM Analysis Ports** (`uvm_analysis_port`) used in monitors for broadcasting transactions.
2. Understand **TLM Analysis Exports/Imp** (`uvm_analysis_imp`) used in scoreboards for receiving transactions.
3. Learn how to implement `write()` functions to receive data from analysis ports.
4. Grasp the role of `uvm_tlm_analysis_fifo` for decoupling components and managing transaction streams.
5. Learn how to build a basic UVM Scoreboard that compares expected data against actual data.

## 📂 Phase Directory Structure
```
phase3_scoreboards/
├── README_PHASE3.md                  # This file
├── axi_monitor.sv                    # Practice file (TODOs)
├── axi_monitor_SOLUTIONS.sv          # Complete solution
├── axi_scoreboard.sv                 # Practice file (TODOs)
└── axi_scoreboard_SOLUTIONS.sv       # Complete solution
```

## 📝 Tasks
- [ ] Complete TODOs in `axi_monitor.sv`
- [ ] Complete TODOs in `axi_scoreboard.sv`
- [ ] Answer questions in `checkpoint_07.md`

## 🔗 Related Documentation
- `docs/concepts/02_scoreboards_analysis_ports.md` - Core concepts and diagrams
- `docs/checkpoints/checkpoint_07.md` - Self-assessment questions
