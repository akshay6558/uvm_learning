# Concept 9: UVM Configuration Database (uvm_config_db)

The `uvm_config_db` is a specialized, typed database used to share configurations and interfaces across the UVM component hierarchy. It prevents the need to pass variables down through every constructor.

## The Problem it Solves

Imagine you have a testbench top, and deep inside an agent, a driver needs the virtual interface to talk to the DUT. Passing this interface through the environment, then the agent, just to get it to the driver is tedious and error-prone.

## How it Works

It functions like a global dictionary, but with hierarchical scope awareness.

```mermaid
graph TD
    Top[Top Module (Sets VIF)] --> DB[(uvm_config_db)]
    DB --> Test[Test (Gets config, Sets fine-tuning)]
    DB --> Env[Env (Passes config down)]
    DB -.-> Agent[Agent]
    DB --> Driver[Driver (Gets VIF)]

    style DB fill:#f9a,stroke:#333,stroke-width:2px
```

## Syntax

The database is strongly typed. You must specify the type of data being passed.

### 1. Setting Data (Usually in top module or test)
`uvm_config_db#(TYPE)::set(CONTEXT, INSTANCE_PATH, FIELD_NAME, VALUE)`

*   **TYPE:** The data type (e.g., `virtual axi_if`, `int`, `my_config_obj`).
*   **CONTEXT:** The component initiating the set (usually `null` if from top module, or `this` if from a component).
*   **INSTANCE_PATH:** A string path to where this configuration should be visible (e.g., `"uvm_test_top.env.agent.*"`).
*   **FIELD_NAME:** A string key to identify the configuration (e.g., `"vif"`).
*   **VALUE:** The actual data being stored.

### 2. Getting Data (Usually in component build_phase)
`uvm_config_db#(TYPE)::get(CONTEXT, INSTANCE_PATH, FIELD_NAME, REF_VARIABLE)`

*   Returns `1` if successful, `0` if it failed (key not found).

## Example: Passing an Interface

**In top.sv:**
```systemverilog
axi_if intf(clk, rst);
initial begin
  // Set the interface. Accessible anywhere under "uvm_test_top"
  uvm_config_db#(virtual axi_if)::set(null, "uvm_test_top.*", "axi_vif", intf);
end
```

**In axi_driver.sv:**
```systemverilog
virtual axi_if vif;

function void build_phase(uvm_phase phase);
  super.build_phase(phase);
  // Get the interface. Use 'this' as context, empty string for path.
  if (!uvm_config_db#(virtual axi_if)::get(this, "", "axi_vif", vif)) begin
    `uvm_fatal("NO_VIF", "Failed to get virtual interface from config_db!")
  end
endfunction
```
