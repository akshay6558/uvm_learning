---
marp: true
theme: default
class: lead
paginate: true
backgroundColor: #f4f4f9
---

# UVM Architecture & Components
## A Visual Guide

---

# The UVM Environment

```mermaid
graph TD
    Test --> Env
    Env --> Agent
    Agent --> Sequencer
    Agent --> Driver
    Agent --> Monitor
    Driver <--> DUT
    Monitor --> DUT
```

- **Agent:** Groups components for a specific interface.
- **Sequencer:** Routes transactions.
- **Driver:** Converts transactions to pin wiggles.
- **Monitor:** Converts pin wiggles to transactions.

---

# uvm_config_db

The "Magic Database" of UVM. Allows passing virtual interfaces, configuration objects, or parameters down the hierarchy without passing them through constructors.

- `uvm_config_db#(virtual axi_if)::set(this, "*", "vif", vif);`
- `uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif);`

Think of it as a dictionary where the key is a string path.

---

# Sequencer vs Driver Flow

```mermaid
sequenceDiagram
    participant Sequence
    participant Sequencer
    participant Driver

    Sequence->>Sequencer: start_item(req)
    Sequencer-->>Sequence: grant
    Sequence->>Sequencer: finish_item(req)
    Sequencer->>Driver: item arrives via get_next_item()
    Driver->>Driver: Drive pins
    Driver->>Sequencer: item_done()
    Sequencer-->>Sequence: finish_item unblocks
```

---

# m_sequencer vs p_sequencer

- **`m_sequencer`:** The generic base class handle (`uvm_sequencer_base`) that every sequence has. It points to the sequencer it is running on.
- **`p_sequencer`:** A typed handle to the specific sequencer class you are using. Created using the `uvm_declare_p_sequencer(my_sequencer)` macro.

*Why?* You need `p_sequencer` if your sequence needs to access specific properties or handles (like a virtual interface or config object) residing in your custom sequencer!

---

# Virtual Sequences

A Virtual Sequence does **not** generate items itself. Instead, it coordinates multiple other sequences running on different sequencers.

```systemverilog
task body();
  axi_read_seq r_seq = axi_read_seq::type_id::create("r_seq");
  axi_write_seq w_seq = axi_write_seq::type_id::create("w_seq");

  fork
    r_seq.start(p_sequencer.read_sqr);
    w_seq.start(p_sequencer.write_sqr);
  join
endtask
```
