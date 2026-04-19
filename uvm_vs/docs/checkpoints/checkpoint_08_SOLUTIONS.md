# Checkpoint 8: UVM Configuration Database (config_db) - SOLUTIONS

## Task 1: Understanding config_db

### Question 1: What are the two primary uses of `uvm_config_db`?
- **Answer:** 1) Passing virtual interfaces from the static top module to dynamic UVM components. 2) Passing configuration parameters or configuration objects hierarchically from higher-level components down to lower-level components.

### Question 2: Why can't we pass a virtual interface directly to an agent's constructor in UVM?
- **Answer:** UVM components are created dynamically during the `build_phase` using the factory (`type_id::create()`). The factory constructor signature `new(name, parent)` is fixed and does not allow passing arbitrary arguments like a virtual interface.

### Question 3: Explain the four arguments of `uvm_config_db::set(context, inst_name, field_name, value)`.
- **Answer:**
  - `context`: The starting point in the UVM hierarchy (usually `this`). Use `null` if calling from a static module.
  - `inst_name`: The relative path string from the context to the target component(s). Can use wildcards like `*`.
  - `field_name`: The unique string key for the specific item being stored.
  - `value`: The actual data/object/interface being stored.

---

## Task 2: Setting and Getting a Virtual Interface

**Part A: In the top module:**
```systemverilog
module top;
  axi_if vif();

  initial begin
    // SOLUTION 1: Set the virtual interface in the config_db
    uvm_config_db#(virtual axi_if)::set(null, "uvm_test_top.env.*", "vif", vif);
    run_test("my_test");
  end
endmodule
```

**Part B: Inside the `axi_driver` class `build_phase`:**
```systemverilog
class axi_driver extends uvm_driver;
  virtual axi_if m_vif;

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // SOLUTION 2 & 3: Get the virtual interface and handle failure
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", m_vif)) begin
      `uvm_fatal("NOVIF", {"virtual interface must be set for: ", get_full_name(), ".vif"})
    end
  endfunction
endclass
```

---

## Task 3: Configuration Objects

### Question 4: Why is it better to pass a configuration object (extending `uvm_object`) rather than many individual integers and strings via `config_db`?
- **Answer:** It's more efficient and maintainable. Instead of making dozens of `set()` and `get()` calls for every individual parameter, you make one call to pass the entire object. It also groups related configurations logically.

### Task: Set an active/passive configuration

```systemverilog
class my_env extends uvm_env;
  axi_agent_config cfg;

  virtual function void build_phase(uvm_phase phase);
    cfg = axi_agent_config::type_id::create("cfg");

    // SOLUTION 4: Configure the object to be passive
    cfg.is_active = UVM_PASSIVE;

    // SOLUTION 5: Set the configuration object for slave_agent2
    uvm_config_db#(axi_agent_config)::set(this, "slave_agent2", "agent_cfg", cfg);
  endfunction
endclass
```
