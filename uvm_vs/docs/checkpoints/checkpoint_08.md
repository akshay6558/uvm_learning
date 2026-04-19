# Checkpoint 8: UVM Configuration Database (config_db)

## Task 1: Understanding config_db

### Question 1: What are the two primary uses of `uvm_config_db`?
- Your answer:

### Question 2: Why can't we pass a virtual interface directly to an agent's constructor in UVM?
- Your answer:

### Question 3: Explain the four arguments of `uvm_config_db::set(context, inst_name, field_name, value)`.
- Your answer:

---

## Task 2: Setting and Getting a Virtual Interface

### Requirement:
You have a testbench top module that instantiates an interface `axi_if vif()`. You need to pass this interface to all agents in `uvm_test_top.env`.

**Part A: In the top module:**
```systemverilog
module top;
  axi_if vif();

  initial begin
    // TODO 1: Set the virtual interface in the config_db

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
    // TODO 2: Get the virtual interface from the config_db
    // TODO 3: Throw a fatal error if the get() fails


  endfunction
endclass
```

---

## Task 3: Configuration Objects

### Question 4: Why is it better to pass a configuration object (extending `uvm_object`) rather than many individual integers and strings via `config_db`?
- Your answer:

### Task: Set an active/passive configuration
You have an agent configuration object. Set it to `UVM_PASSIVE` for `slave_agent2`.

```systemverilog
class my_env extends uvm_env;
  axi_agent_config cfg;

  virtual function void build_phase(uvm_phase phase);
    cfg = axi_agent_config::type_id::create("cfg");
    // TODO 4: Configure the object to be passive


    // TODO 5: Set the configuration object for slave_agent2

  endfunction
endclass
```
