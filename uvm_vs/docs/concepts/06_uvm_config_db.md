# Concept 6: UVM Fundamentals - config_db

## What is `uvm_config_db`?

The `uvm_config_db` (Universal Verification Methodology Configuration Database) is a powerful, centralized mechanism for passing configuration objects, virtual interfaces, and simple variables between different UVM components without the need for direct hierarchical connections. It acts as a global dictionary or registry.

### 1. The Core Idea

Imagine a postal system where you can drop a package (the value) into a mailbox (the database) with a specific label (the string key) and an intended recipient (the path). Any component can check the database for packages addressed to it or its sub-components.

### 2. Syntax Overview

The syntax involves a parameterized class with static methods: `set()` and `get()`.

```systemverilog
uvm_config_db#(TYPE)::set(CONTEXT, INSTANCE_NAME, FIELD_NAME, VALUE);
uvm_config_db#(TYPE)::get(CONTEXT, INSTANCE_NAME, FIELD_NAME, VALUE);
```

### 3. Key Parameters Explained

- **`TYPE`**: The data type you are storing (e.g., `virtual my_if`, `int`, `my_config_class`). This must match exactly on both sides.
- **`CONTEXT`**: The starting point in the UVM hierarchy for the search. Usually `this` (the current component) or `null` (the very top).
- **`INSTANCE_NAME`**: A string representing the path to the target component(s), relative to the `CONTEXT`. You can use wildcards (`*`).
- **`FIELD_NAME`**: A string identifier (the "key" or "label") for the value.
- **`VALUE`**: The actual data being stored (in `set`) or a variable to receive the data (in `get`).

### 4. Common Use Cases

#### a. Passing Virtual Interfaces
The testbench top module (which is static SystemVerilog) needs to pass the physical interface handle to the UVM environment (which is class-based).

```systemverilog
// In top module (tb_top.sv)
initial begin
  // 1. Set the virtual interface in the database at the very top ("null")
  //    Targeting any component under "uvm_test_top.env.agent*"
  uvm_config_db#(virtual axi_if)::set(null, "uvm_test_top.env.agent*", "vif", axi_if_inst);
end
```

```systemverilog
// Inside the driver (axi_driver.sv)
virtual axi_if vif;

function void build_phase(uvm_phase phase);
  super.build_phase(phase);
  // 2. Get the virtual interface from the database
  //    Check the current context ("this") for the key "vif"
  if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) begin
    `uvm_fatal("NOVIF", "Virtual interface not found in config_db")
  end
endfunction
```

#### b. Passing Configuration Objects
A test sets up a configuration object (e.g., defining agent active/passive modes) and passes it down to the environment and agents.

```systemverilog
// In the test (my_test.sv)
my_env_config cfg;

function void build_phase(uvm_phase phase);
  cfg = my_env_config::type_id::create("cfg");
  cfg.has_scoreboard = 1;

  // Set the configuration object for the environment
  uvm_config_db#(my_env_config)::set(this, "env", "env_cfg", cfg);
endfunction
```

### 5. Why is this useful?

- **Decoupling**: Components don't need hardcoded references to each other.
- **Flexibility**: Tests can easily override configurations set by the environment or agent without changing the component's internal code.
- **Scalability**: Works seamlessly with deeply nested hierarchies.

## Check Your Understanding

- What happens if the `TYPE` parameter in `set()` and `get()` doesn't match?
- Why do we typically use `null` as the context when calling `set()` from the static `initial` block in `tb_top`?
- How does the `INSTANCE_NAME` wildcard (`*`) help in setting configurations for multiple agents?
