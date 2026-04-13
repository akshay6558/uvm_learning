# Phase 3: UVM Components Deep Dive

## 📚 Learning Objectives
After understanding sequences (Phases 1 & 2), we now focus on the key UVM components that make up the environment.

1. **`uvm_config_db`**: Understanding how to pass configurations and virtual interfaces down the hierarchy.
2. **Monitors and Agents**: Writing passive/active agents and observing transactions.
3. **Sequencer Architecture & Macros**: Deep dive into `m_sequencer`, `p_sequencer`, and sequencer macros like `uvm_declare_p_sequencer`.
4. **Environment construction**: Connecting agents to scoreboards and coverage collectors.

## 🗂️ File Structure
- `config_db_practice.sv` / `_SOLUTIONS.sv`: Using set/get with config_db.
- `monitor_agent_practice.sv` / `_SOLUTIONS.sv`: Implementing a UVM monitor and agent.
- `sequencer_macros.sv` / `_SOLUTIONS.sv`: Understanding `m_sequencer` vs `p_sequencer`.

## 📝 Instructions
- Complete the exercises in the practice files marked with `// TODO`.
- Compare your answers with the `_SOLUTIONS.sv` files.
- Refer to `docs/concepts/05_uvm_config_db_monitor.md` and `docs/concepts/06_uvm_sequencer_macros.md` for theory.
- Take `docs/checkpoints/checkpoint_07.md` to test your knowledge.
