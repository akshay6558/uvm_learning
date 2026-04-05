# Concept 3: UVM Config DB (`uvm_config_db`)

## What is it?

The `uvm_config_db` is essentially a global, typed, hierarchical database that UVM provides. It's the standard way to pass information (like virtual interfaces, configuration objects, or simple variables) from one part of the testbench to another, without needing direct references or hardcoded paths.

Think of it as a mail system:
1. The **Test** (or module top) "sets" (mails) an envelope containing some data to a specific address.
2. The **Component** (like a driver) "gets" (retrieves) that envelope when it needs it.

## Syntax

```systemverilog
uvm_config_db#(TYPE)::set(CONTEXT, INST_NAME, FIELD_NAME, VALUE);
uvm_config_db#(TYPE)::get(CONTEXT, INST_NAME, FIELD_NAME, VALUE);
```

### The 4 Arguments Explained:

1. **`TYPE`**: The type of the data you are passing (e.g., `virtual axi_if`, `int`, `my_config_obj`). **Must match exactly** between set and get.
2. **`CONTEXT`**: The starting point in the UVM hierarchy (usually `this` or `uvm_root::get()`).
3. **`INST_NAME`**: The relative path from the `CONTEXT` to where the data should apply. You can use wildcards (`*`).
4. **`FIELD_NAME`**: The unique "key" or "label" for this specific piece of data.
5. **`VALUE`**: The actual data being stored (in `set`) or a variable to store the retrieved data (in `get`).

## Common Use Cases

### 1. Passing a Virtual Interface (from top to test/driver/monitor)

**In module top:**
```systemverilog
axi_if vif(clk, reset);
initial begin
  // Set the interface. Context is null (top level). Path is "*".
  uvm_config_db#(virtual axi_if)::set(null, "*", "vif", vif);
end
```

**In Driver:**
```systemverilog
virtual axi_if vif;
function void build_phase(uvm_phase phase);
  // Get the interface.
  if(!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
    `uvm_fatal("NO_VIF", "Virtual interface not found!")
endfunction
```

### 2. Passing a Configuration Object (from Test to Env/Agent)

It's bad practice to use `uvm_config_db` for dozens of individual variables. Instead, pack them into a `uvm_object` and pass the object.

**In Test:**
```systemverilog
env_cfg = axi_env_config::type_id::create("env_cfg");
env_cfg.is_active = UVM_ACTIVE;
env_cfg.num_masters = 2;
// Send to the env and everything below it
uvm_config_db#(axi_env_config)::set(this, "env*", "cfg", env_cfg);
```

**In Agent:**
```systemverilog
axi_env_config cfg;
function void build_phase(uvm_phase phase);
  if(!uvm_config_db#(axi_env_config)::get(this, "", "cfg", cfg))
    `uvm_fatal("NO_CFG", "Config object not found!")

  if(cfg.is_active == UVM_ACTIVE) begin
    // Build driver and sequencer
  end
endfunction
```

## Best Practices
1. **Always check the return value of `get()`.** If it returns 0, the data wasn't found, and you will likely get a null pointer exception later. Use `uvm_fatal` to catch this early in `build_phase`.
2. **Set early, Get late.** Usually, you `set` in the test's `build_phase` (or module top) and `get` in the component's `build_phase`.
3. **Use configuration objects.** Bundle related settings together.
4. **Watch out for typos.** The `FIELD_NAME` is just a string. A typo here is the #1 cause of config DB bugs!
