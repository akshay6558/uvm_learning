# Phase 3: Advanced UVM Components & Architecture

## 🎯 Learning Objectives

Now that we understand basic sequences and multi-agent coordination, it's time to solidify the architecture and configuration of UVM verification environments.

1. **UVM Configuration Database (uvm_config_db)**
   - Passing virtual interfaces from testbench to environment
   - Passing configuration objects down the hierarchy
2. **Monitors and Agents**
   - Writing passive monitors
   - Assembling Active vs Passive agents
3. **Sequencer Internals (m_sequencer vs p_sequencer)**
   - Understanding sequencer class hierarchies
   - When and how to use the `uvm_declare_p_sequencer` macro

## 🗂️ Files in this Phase

- `config_db_practice.sv` & `config_db_practice_SOLUTIONS.sv`
- `axi_monitor.sv` & `axi_monitor_SOLUTIONS.sv`
- `axi_agent.sv` & `axi_agent_SOLUTIONS.sv`
- `m_seq_p_seq_practice.sv` & `m_seq_p_seq_practice_SOLUTIONS.sv`

Complete the `// TODO` sections in the practice files and compare with the solutions!
