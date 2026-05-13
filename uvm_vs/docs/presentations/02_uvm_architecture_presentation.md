---
marp: true
theme: default
paginate: true
header: 'UVM Architecture Visualized'
footer: 'UVM Learning Journey'
---

# Visualizing UVM Architecture
## A Conceptual Guide

---

# The uvm_config_db

Think of it as a hierarchical Dictionary/HashMap for your testbench.

*   **Top Level (Test):** Uses `set()` to put a virtual interface into the database.
*   **Bottom Level (Driver/Monitor):** Uses `get()` to retrieve the virtual interface.
*   Uses paths (e.g., `uvm_test_top.env.agent.*`) to restrict who can see the data.

---

# The Sequence Flow Handshake

1.  **Sequence** calls `start_item(req)`. It asks the Sequencer for permission.
2.  **Sequencer** grants permission.
3.  **Sequence** randomizes the `req`.
4.  **Sequence** calls `finish_item(req)`. It hands the item to the Sequencer.
5.  **Driver** (in a forever loop) calls `get_next_item(req)` to pull it from the Sequencer.
6.  **Driver** wiggles the physical pins.
7.  **Driver** calls `item_done(rsp)`. Handshake complete!

---

# Sequencer Flavors: m_ vs p_

*   `m_sequencer`: The default handle present in *every* `uvm_sequence`. It's of type `uvm_sequencer_base`. You can't access custom properties through it.
*   `p_sequencer`: A handle to your *specific* sequencer type (e.g., `axi_sequencer`). Created using the `` `uvm_declare_p_sequencer`` macro. Allows access to custom variables stored in your sequencer.

---

# Virtual Sequences

A Virtual Sequence is the orchestra conductor.

*   It does **not** generate transaction items (like `req`) itself.
*   It does **not** run on a physical sequencer connected to a driver.
*   It starts *other* sequences on *their* respective sequencers to coordinate complex traffic (e.g., starting an AXI Master and an AXI Slave sequence concurrently).
