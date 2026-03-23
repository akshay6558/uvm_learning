# Concept 5: uvm_config_db

## What is uvm_config_db?

The `uvm_config_db` (Universal Verification Methodology Configuration Database) is a powerful mechanism used to pass configuration information between different components in a UVM testbench without requiring explicit, hard-coded connections. It acts like a global, hierarchical dictionary or lookup table.

It relies on a "set" and "get" mechanism, organized by the UVM component hierarchy.

### Why is it used?
1. **Passing Interfaces:** The most common use case is passing virtual interfaces from the top-level SystemVerilog module (static context) down to the UVM drivers and monitors (class/dynamic context).
2. **Component Configuration:** Passing configuration objects (e.g., `axi_env_cfg`) to define agent behavior (active vs. passive, number of masters/slaves).
3. **Decoupling:** Eliminates the need to pass variables through many layers of intermediate constructors.

## How does it work?

```mermaid
flowchart TD
    A[Top Module: Set Interface] -->|uvm_config_db::set()| DB[(Config DB)]
    B[Test: Set Env Config] -->|uvm_config_db::set()| DB

    DB -->|uvm_config_db::get()| C[Env: Get Env Config]
    DB -->|uvm_config_db::get()| D[Driver: Get Interface]
    DB -->|uvm_config_db::get()| E[Monitor: Get Interface]

    style DB fill:#f9f,stroke:#333,stroke-width:4px
```

### The `set` Method

Used to store an item in the database.

```systemverilog
// Syntax: uvm_config_db#(type)::set(context, inst_name, field_name, value)
uvm_config_db#(virtual axi_if)::set(null, "uvm_test_top.env.agent.*", "vif", vif_inst);
```

- **type:** The data type being stored (e.g., `virtual axi_if` or `int`).
- **context:** The handle of the component calling `set()`. Use `this` if inside a UVM component, or `null` if in a static module (like `top.sv`).
- **inst_name:** A string defining the hierarchical path where the setting applies. You can use wildcards (`*`).
- **field_name:** The string key (name) used to store the value.
- **value:** The actual data or handle being stored.

### The `get` Method

Used to retrieve an item from the database. It returns a boolean (`1` if successful, `0` if not found).

```systemverilog
// Syntax: uvm_config_db#(type)::get(context, inst_name, field_name, value_var)
if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", m_vif)) begin
  `uvm_fatal("NO_VIF", "Could not get virtual interface from config_db")
end
```

- **context:** The calling component (`this`).
- **inst_name:** Usually `""` (empty string) meaning "look at my exact hierarchical path".
- **field_name:** The key used when the value was set.
- **value_var:** The variable where the retrieved value will be stored.

## Best Practices

1. **Top-Down Configuration:** Usually, higher-level components (Test, Env) `set` configurations for lower-level components (Agents, Drivers) to `get`.
2. **Wildcards CAREFULLY:** Using `"*"` in `inst_name` during a `set` is powerful but can accidentally override settings if paths conflict. Prefer being explicit when possible.
3. **Always Check Return Value:** Never assume a `get` succeeds. Always check the return value and issue a `uvm_fatal` if a required config (like a virtual interface) is missing.

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
