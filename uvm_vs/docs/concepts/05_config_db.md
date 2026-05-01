# Concept 5: Configuration Database (uvm_config_db)

The `uvm_config_db` is a type-safe associative array (database) used to pass configuration objects, virtual interfaces, and single variables down the UVM hierarchy without needing to pass them explicitly through constructors.

## How It Works

It operates on a strictly structured "Set" and "Get" mechanism.

```mermaid
graph TD
    subgraph Top Module
        A[uvm_config_db::set]
    end

    subgraph Testbench Hierarchy
        B[uvm_test]
        C[uvm_env]
        D[uvm_agent]
        E[uvm_driver]
    end

    A -->|Path: uvm_test_top.env.agent.driver| E
    A -.->|Stores VIF in DB| DB[(uvm_config_db)]
    E -.->|Retrieves VIF| DB
    E -->|uvm_config_db::get| F[Virtual Interface]
```

## Syntax

### 1. SET (Placing data into the DB)
Usually done at the top module (for interfaces) or the `uvm_test` level (for config objects).

```systemverilog
uvm_config_db#(TYPE)::set(CONTEXT_HANDLE, "PATH_STRING", "FIELD_NAME", VALUE);
```
*   **TYPE**: The exact type of the variable (e.g., `virtual axi_if`, `int`, `axi_config`).
*   **CONTEXT_HANDLE**: Usually `null` (if called from module) or `this` (if called from a UVM component).
*   **PATH_STRING**: Which components are allowed to see this? `"*"` means anyone below the context.
*   **FIELD_NAME**: The lookup key.
*   **VALUE**: The actual data being stored.

**Example (Top Module):**
```systemverilog
uvm_config_db#(virtual axi_if)::set(null, "*", "vif", axi_intf);
```

### 2. GET (Retrieving data from the DB)
Usually done in the `build_phase` of lower-level components.

```systemverilog
uvm_config_db#(TYPE)::get(CONTEXT_HANDLE, "PATH_STRING", "FIELD_NAME", LOCAL_VARIABLE);
```

**Example (Driver):**
```systemverilog
if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
  `uvm_fatal("NO_VIF", "Virtual interface not found in config_db!")
end
```

## Best Practices
1. **Always check the return value of `get()`**. If it returns 0, the item wasn't found, which usually means a fatal configuration error.
2. Group related configurations into a single `uvm_object` (e.g., `axi_env_config`) and pass the single object handle through the DB, rather than doing 50 individual `set()` calls for integers and booleans.