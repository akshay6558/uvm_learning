# UVM Configuration Database (`uvm_config_db`)

The `uvm_config_db` is a type-safe, hierarchical database used to pass data between different parts of a UVM testbench. It is the standard way to pass virtual interfaces from the static module space (the `tb_top`) to the dynamic class space (the UVM environment).

## How It Works

It acts like a global key-value store, but it is aware of the UVM component hierarchy.

```mermaid
graph TD
    subgraph uvm_config_db
    DB[(Global Database)]
    end

    TOP[tb_top module] -->|set() interface| DB
    TEST[uvm_test] -->|set() config object| DB

    DB -->|get() interface| DRV[uvm_driver]
    DB -->|get() config object| AGT[uvm_agent]
```

## 1. Setting and Getting an Interface

**In the `tb_top` (Module Space):**
```systemverilog
// Interface instantiation
axi_if vif(clk, reset);

initial begin
  // Syntax: uvm_config_db#(Type)::set(Context, Instance_Path, Field_Name, Value)
  uvm_config_db#(virtual axi_if)::set(null, "uvm_test_top.*", "vif", vif);
end
```

**In a UVM Component (Class Space, e.g., Driver):**
```systemverilog
class my_driver extends uvm_driver#(my_transaction);
  virtual axi_if vif;

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Syntax: uvm_config_db#(Type)::get(Context, Instance_Path, Field_Name, Output_Var)
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "Virtual interface not found in config db")
  endfunction
endclass
```

## 2. Setting Configuration Objects

Often, instead of passing many individual integers or strings, we group them into a Configuration Object (derived from `uvm_object`) and pass the handle through the `uvm_config_db`.

```systemverilog
class agent_config extends uvm_object;
  uvm_active_passive_enum is_active = UVM_ACTIVE;
  // ... other properties
endclass
```
