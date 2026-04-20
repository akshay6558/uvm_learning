# Phase 3: UVM Architecture Fundamentals

## 🎯 Learning Objectives

Now that the basics of generating stimulus and multi-agent coordination are established, this phase delves into the structural and architectural mechanisms of UVM.

1.  **UVM Configuration Database (`uvm_config_db`):** Understanding how to pass hierarchical configurations and virtual interfaces without relying on global variables.
2.  **UVM Component Architecture:** The difference between `uvm_object` and `uvm_component`, understanding phases, and how the component tree is built.
3.  **Sequencer Details (`m_sequencer` vs. `p_sequencer`):** Deep dive into the default sequencer handle and how to cast it to a custom sequencer to access hardware-specific resources.

## 🗂️ Files in this Phase

*   `uvm_config_db_practice.sv`: Practice file for setting and getting config_db elements.
*   `uvm_config_db_practice_SOLUTIONS.sv`: Solutions for config_db practice.
*   `uvm_m_p_sequencer.sv`: Practice file for casting m_sequencer to p_sequencer.
*   `uvm_m_p_sequencer_SOLUTIONS.sv`: Solutions for sequencer casting.

## 📖 Related Concepts

*   [Concept 09: UVM Config DB](../docs/concepts/09_uvm_config_db.md)
*   [Concept 10: UVM Component Architecture](../docs/concepts/10_uvm_components_arch.md)
*   [Concept 11: m_sequencer vs p_sequencer](../docs/concepts/11_uvm_m_vs_p_sequencer.md)

## ✅ Checkpoints

*   [Checkpoint 08: UVM Architecture](../docs/checkpoints/checkpoint_08.md)
