# Concept 2: UVM Components vs UVM Objects

## The Big Difference

In UVM, everything stems from `uvm_void`, but practically speaking, things fall into two main buckets: **Components** and **Objects** (Data).

| Feature | `uvm_component` | `uvm_object` |
|---|---|---|
| **Examples** | Agent, Monitor, Driver, Env, Test | Transaction (sequence_item), Sequence, Config Object |
| **Lifecycle** | Created during `build_phase`, persists for entire simulation | Created and destroyed dynamically (e.g. per transaction) |
| **Phasing** | Yes (`build_phase`, `run_phase`, etc.) | No |
| **Hierarchy** | Yes (has a parent, forms a tree) | No (flat, independent objects) |
| **Instantiation** | `type_id::create("name", parent)` | `type_id::create("name")` |

## Why the Split?

**Components form the physical testbench structure.** They are the "hardware" of your testbench. Once you build the house (environment), you don't keep adding rooms during the simulation.

**Objects are the data flowing through the structure.** They are the "water" flowing through the pipes. You create thousands of transactions, send them around, and then they are garbage collected.

## Hierarchy matters for Components

Every component MUST have a parent (except the top-level test). This creates the hierarchical path:
`uvm_test_top.env.agent.monitor`

This path is crucial because it's how you:
1. Target configurations using `uvm_config_db`
2. Enable/disable verbosity levels for specific parts of the testbench
3. Override specific components using the factory

## Rule of Thumb

If it represents a permanent piece of your verification infrastructure, it's a `uvm_component`.
If it represents data, stimulus, or configuration settings, it's a `uvm_object`.
