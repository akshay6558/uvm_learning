# Concept 06: UVM Configuration Database (`uvm_config_db`)

The `uvm_config_db` is a type-safe database used to share configurations, virtual interfaces, and other objects across the UVM component hierarchy without hardcoding paths.

## How it Works
It operates on a set/get paradigm. Higher-level components (like the test or env) `set` values, and lower-level components (like drivers or monitors) `get` those values.

### Setting a Virtual Interface
Typically done in the top-level testbench module to pass the interface to the UVM world.

```systemverilog
module top;
  axi_if vif(clk, rst);

  initial begin
    // uvm_config_db#(type)::set(context, inst_name, field_name, value)
    uvm_config_db#(virtual axi_if)::set(null, "uvm_test_top.*", "vif", vif);
    run_test("my_test");
  end
endmodule
```

### Getting a Virtual Interface
Typically done in the build_phase of a driver or monitor.

```systemverilog
class my_driver extends uvm_driver #(my_txn);
  virtual axi_if vif;

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // uvm_config_db#(type)::get(context, inst_name, field_name, value)
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "Virtual interface not found in config_db!")
    end
  endfunction
endclass
```

## `uvm_config_db` vs `uvm_resource_db`
- `uvm_config_db` is built on top of `uvm_resource_db`.
- `uvm_config_db` is **hierarchy-aware**. It prioritizes sets made higher in the component tree (e.g., `uvm_test` over `uvm_env`). This is usually the desired behavior, making it the standard choice.