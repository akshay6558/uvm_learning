# 05. The UVM Configuration Database (uvm_config_db)

The `uvm_config_db` provides a robust, typed mechanism to store and retrieve data across the UVM component hierarchy without hardcoding paths.

## Key Concepts

### 1. Set and Get
- **Set:** `uvm_config_db#(TYPE)::set(context, inst_name, field_name, value)`
- **Get:** `uvm_config_db#(TYPE)::get(context, inst_name, field_name, value)`

```mermaid
graph TD
    Top[Top Module] -->|set virtual interface| DB[(uvm_config_db)]
    DB -->|get virtual interface| Drv[Driver]
    DB -->|get virtual interface| Mon[Monitor]
```

### 2. Common Usage: Passing Virtual Interfaces
The most common use case is passing the SystemVerilog interface (`virtual interface`) from the static `tb_top` to the dynamic UVM class components (Driver/Monitor).

```systemverilog
// In tb_top.sv
initial begin
  uvm_config_db#(virtual axi_if)::set(null, "uvm_test_top*", "vif", axi_if_inst);
end

// In axi_driver.sv build_phase
if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
  `uvm_fatal("NOVIF", "Virtual interface not found!")
end
```

### 3. Passing Configuration Objects
Instead of passing individual variables (like `is_active`, `has_coverage`), group them into a Configuration Object (derived from `uvm_object`) and pass the object handle via the `uvm_config_db`.
