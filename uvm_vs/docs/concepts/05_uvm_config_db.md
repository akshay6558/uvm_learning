# Concept 05: UVM Config DB

## The `uvm_config_db` mechanism
The `uvm_config_db` is a type-safe, global configuration database built into UVM. It allows you to pass variables, virtual interfaces, and other objects from one part of the testbench hierarchy (usually higher up, like the `test` or `env`) down to lower-level components (like `agents` or `drivers`) without hardcoding paths.

### Why use `uvm_config_db`?
- **Hierarchy Independence:** Components don't need to know where they sit in the testbench.
- **Reusability:** A component can be instantiated anywhere, and as long as the correct configuration is set for its path, it will work.

### Set and Get Operations
The database operates on a simple put/get principle based on:
1.  **Context (cntxt):** The component making the call.
2.  **Instance Name (inst_name):** The hierarchical path or wildcard to match where the configuration should apply.
3.  **Field Name (field_name):** The name/key of the item being stored.
4.  **Value (value):** The actual data being stored or retrieved.

### Configuration Flow Visualization

```mermaid
flowchart TD
    Test[Test Component] -- uvm_config_db::set() --> DB[(UVM Config DB)]
    DB -- uvm_config_db::get() --> Env[Env Component]
    DB -- uvm_config_db::get() --> Agent[Agent Component]
    DB -- uvm_config_db::get() --> Driver[Driver Component]
```

#### Example Usage

**Setting an Interface in the Top Module:**
```systemverilog
// From top module (context is usually null)
uvm_config_db#(virtual axi_if)::set(null, "*", "vif", axi_intf);
```

**Getting the Interface in the Driver:**
```systemverilog
// Inside driver build_phase (context is 'this')
if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
    `uvm_fatal("NO_VIF", "Virtual interface not found in config_db")
end
```