# Concept: uvm_config_db Usage

The `uvm_config_db` is UVM's mechanism for passing configuration data, virtual interfaces, and handles across the component hierarchy without needing to route them through ports or method arguments.

## Basic Syntax

### Set (Store in DB)
```systemverilog
uvm_config_db#(TYPE)::set(context, "inst_name", "field_name", value);
```
- **TYPE:** The data type (e.g., `virtual axi_if`, `int`, `my_config_obj`).
- **context:** A component handle (usually `this` or `null`).
- **inst_name:** Path relative to the context (e.g., `"*"` for everywhere, `"env.agent.*"`).
- **field_name:** The string key to lookup.
- **value:** The actual data to store.

### Get (Retrieve from DB)
```systemverilog
uvm_config_db#(TYPE)::get(context, "inst_name", "field_name", variable);
```
- Returns `1` if successful, `0` if the key doesn't exist.

## Common Use Cases

### 1. Passing Virtual Interfaces from Module to Testbench
This is the most common use case. Interfaces exist in the static module hierarchy, but UVM components are dynamic classes.

```mermaid
graph TD
    A[top module] -->|set virtual interface| B((config_db))
    B -->|get virtual interface| C[uvm_driver]
    B -->|get virtual interface| D[uvm_monitor]
```

### 2. Passing Configuration Objects
Instead of setting many individual variables, wrap them in a configuration object and pass the handle.

```systemverilog
// In test:
my_agent_cfg cfg = new();
cfg.is_active = UVM_ACTIVE;
uvm_config_db#(my_agent_cfg)::set(this, "*agent*", "cfg", cfg);
```
