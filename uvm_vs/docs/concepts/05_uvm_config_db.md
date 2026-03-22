# Concept 5: UVM Config DB

## The `uvm_config_db` mechanism

The `uvm_config_db` is a type-safe, hierarchical database used in UVM to pass configuration objects, virtual interfaces, and parameters down the component hierarchy without needing direct connections.

### Key Methods:
1. `set()`: Places an item into the database at a specific path.
2. `get()`: Retrieves an item from the database.

### Syntax:
```systemverilog
uvm_config_db#(TYPE)::set(CONTEXT, INST_NAME, FIELD_NAME, VALUE);
uvm_config_db#(TYPE)::get(CONTEXT, INST_NAME, FIELD_NAME, VALUE_VAR);
```

### Passing Virtual Interfaces
A common use case is passing the SystemVerilog interface from the top-level testbench to the UVM Driver and Monitor.

```systemverilog
// Top-level module
module top;
  axi_if vif(clk);

  initial begin
    // Store 'vif' in the database for all components (*)
    uvm_config_db#(virtual axi_if)::set(null, "*", "vif", vif);
    run_test("my_test");
  end
endmodule

// UVM Driver
class axi_driver extends uvm_driver#(axi_item);
  virtual axi_if vif;

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Retrieve 'vif' from the database
    if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NO_VIF", "Virtual interface not found in config_db")
  endfunction
endclass
```

```mermaid
graph TD
    subgraph Testbench Top
        Top[top.sv] --> |set vif| DB((uvm_config_db))
    end

    subgraph UVM Hierarchy
        Test[my_test]
        Env[my_env]
        Agent[my_agent]
        Driver[my_driver] --> |get vif| DB
        Monitor[my_monitor] --> |get vif| DB

        Test --> Env
        Env --> Agent
        Agent --> Driver
        Agent --> Monitor
    end
```

### Passing Configuration Objects
Instead of passing individual parameters, group them into a configuration object and pass the object handle.

```systemverilog
// Configuration object
class axi_agent_config extends uvm_object;
  bit is_active = UVM_ACTIVE;
  int num_slaves = 2;
  // ...
endclass

// Environment
class my_env extends uvm_env;
  axi_agent_config m_cfg;

  function void build_phase(uvm_phase phase);
    m_cfg = axi_agent_config::type_id::create("m_cfg");
    m_cfg.is_active = UVM_PASSIVE;

    // Pass to specific agent path ("*agent_inst*")
    uvm_config_db#(axi_agent_config)::set(this, "*agent_inst*", "agent_cfg", m_cfg);
  endfunction
endclass
```
