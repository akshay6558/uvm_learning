# Phase 4: UVM Architecture and Components

## 🎯 Phase Overview
This phase introduces the architectural building blocks of the Universal Verification Methodology (UVM). Now that the SystemVerilog foundation is solid, we will explore how UVM components communicate, are configured, and interact within a testbench environment.

## 📚 Topics Covered
1. **UVM Configuration Database (`uvm_config_db`)**
   - Setting and getting configurations
   - Passing virtual interfaces from module space to class space

2. **UVM Monitors and Agents**
   - Active vs. Passive Agents
   - Monitor responsibilities (Passive observation, TLM analysis ports)
   - Component hierarchy (Env -> Agent -> Monitor/Driver/Sequencer)

3. **Sequencer Architecture (`m_sequencer` vs `p_sequencer`)**
   - The default `m_sequencer` handle
   - Why and when to use `uvm_declare_p_sequencer`
   - Accessing agent/env configurations from inside a sequence

## 🗂️ File Structure
- `uvm_config_db_practice.sv` - Practice passing interfaces and config objects
- `uvm_monitor_agent_practice.sv` - Practice structuring agents and analysis ports
- `*_SOLUTIONS.sv` - Complete solutions for comparison

## ✅ Completion Criteria
- Complete all `TODO` sections in the practice files.
- Compare with `_SOLUTIONS.sv` files.
- Complete `checkpoint_08.md` to verify understanding.
