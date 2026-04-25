# Checkpoint 10 Solutions: Sequencers

1.  **What is the difference between `m_sequencer` and `p_sequencer`?**
    - **Answer:** `m_sequencer` is the default handle of base type `uvm_sequencer_base` provided by UVM. `p_sequencer` is a typed handle (e.g., of type `my_axi_sequencer`) that has been downcasted from `m_sequencer`.

2.  **When is it absolutely necessary to use `p_sequencer` in a sequence?**
    - **Answer:** It is only necessary when the sequence needs to access custom properties, configuration objects, or virtual interfaces that are stored specifically inside your custom sequencer component. If the sequence is only generating items, `m_sequencer` is fine.

3.  **How do you generate the `p_sequencer` handle in your sequence class?**
    - **Answer:** By using the macro `` `uvm_declare_p_sequencer(SEQUENCER_TYPE) `` inside the sequence class definition.
