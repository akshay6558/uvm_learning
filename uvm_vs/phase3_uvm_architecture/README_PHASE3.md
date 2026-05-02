# Phase 3: UVM Architecture & Configuration

## 🎯 Learning Objectives

This phase explores the structural components of UVM beyond basic sequences and drivers, focusing on how the environment is assembled, configured, and how components communicate.

### Topics Covered
1. **UVM Configuration Database (`uvm_config_db`)**
   - Setting and getting virtual interfaces and configuration objects.
   - Scope and precedence rules.
2. **Monitors and Agents**
   - Building passive vs. active agents.
   - Monitor implementation and analysis ports.
   - Agent assembly (Driver + Sequencer + Monitor).
3. **Sequencer Architecture (`m_sequencer` vs `p_sequencer`)**
   - Understanding the default `m_sequencer`.
   - Casting to a specific sequencer type using `$cast` or `uvm_declare_p_sequencer`.
   - Accessing sequencer properties from a sequence.

## 🗂️ File Structure

- `config_db_practice.sv` / `config_db_practice_SOLUTIONS.sv`
- `monitor_agent_practice.sv` / `monitor_agent_practice_SOLUTIONS.sv`
- `sequencer_macros.sv` / `sequencer_macros_SOLUTIONS.sv`

## 📝 Instructions
Each file contains `// TODO` comments for you to practice building UVM architecture components. Compare your answers with the `_SOLUTIONS.sv` files. Review `docs/concepts/05_uvm_architecture_config_db.md` for architectural diagrams, memory maps, and transaction flows.
