# Concept 5: Analysis Ports

## The Observer Pattern

UVM uses TLM (Transaction Level Modeling) Analysis Ports to implement a broadcast mechanism based on the Observer software design pattern.

### Why do we need them?
In a testbench, a monitor watches the bus and creates transaction objects. The monitor shouldn't care who needs this data (scoreboard, coverage collector, etc.). It just needs to shout: "Hey! A transaction happened!"

## Key Components

1. **`uvm_analysis_port`**: The broadcaster (usually in a Monitor).
2. **`uvm_analysis_export`**: An intermediate routing node.
3. **`uvm_analysis_imp`**: The final destination (usually in a Scoreboard or Subscriber). The component with an `imp` MUST implement a `write()` function.

## The Connection Flow

```
Monitor (Port)  ------>  Agent (Export)  ------>  Env (Export)  ------>  Scoreboard (Imp)
```

## How to use them

### 1. In the Monitor (The Broadcaster)
```systemverilog
class my_monitor extends uvm_monitor;
  // 1. Declare the port
  uvm_analysis_port #(my_transaction) item_collected_port;

  function void build_phase(uvm_phase phase);
    // 2. Create the port
    item_collected_port = new("item_collected_port", this);
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
      my_transaction tx = new();
      // ... sample signals from bus into tx ...

      // 3. Broadcast!
      item_collected_port.write(tx);
    end
  endtask
endclass
```

### 2. In the Scoreboard (The Receiver)
```systemverilog
// Notice the special macro defining the imp type
`uvm_analysis_imp_decl(_monitor_data)

class my_scoreboard extends uvm_scoreboard;
  // 1. Declare the implementation port
  uvm_analysis_imp_monitor_data #(my_transaction, my_scoreboard) mon_export;

  function void build_phase(uvm_phase phase);
    // 2. Create the port
    mon_export = new("mon_export", this);
  endfunction

  // 3. The write function MUST be implemented!
  // The name matches the suffix defined in the macro
  virtual function void write_monitor_data(my_transaction tx);
    // ... do something with the data ...
    `uvm_info("SCB", $sformatf("Received: %s", tx.convert2string()), UVM_LOW)
  endfunction
endclass
```

## Ah-ha Moments
- A `uvm_analysis_port` can be connected to ZERO, ONE, or MANY `uvm_analysis_imp`s. It's a true broadcast.
- The `write()` function executes immediately in the same thread as the monitor calling it. Therefore, `write()` must be a function (cannot consume time).