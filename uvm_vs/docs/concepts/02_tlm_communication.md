# Concept 2: Transaction Level Modeling (TLM) Communication

## The Problem
In hardware, components connect via wires. In UVM, we want verification components (like Monitors, Scoreboards, and Coverage collectors) to communicate flexibly. If a Monitor had a direct pointer to a Scoreboard, it couldn't be reused in an environment without that specific Scoreboard.

## The Solution: TLM
UVM uses **Transaction Level Modeling (TLM)** for component communication. Components connect via "Ports" and "Exports".

### TLM Ports and Exports

1.  **Port:** The component *initiating* the communication. Think of it as a plug.
2.  **Export:** The component *providing the implementation* of the communication method. Think of it as a socket.

### The Analysis Port
The most common TLM connection in UVM is the **Analysis Port** (`uvm_analysis_port`). It implements a 1-to-many "broadcast" pattern.

*   **Broadcaster (e.g., Monitor):** Has a `uvm_analysis_port`. It calls `port.write(transaction)`.
*   **Listener (e.g., Scoreboard, Coverage):** Has a `uvm_analysis_export` (specifically `uvm_analysis_imp`). It MUST implement a `write()` function to receive the transaction.

### Example: Monitor to Scoreboard

**1. The Monitor (Broadcaster):**
```systemverilog
class axi_monitor extends uvm_monitor;
  // 1. Declare the port
  uvm_analysis_port #(axi_seq_item) item_collected_port;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // 2. Create the port in the constructor
    item_collected_port = new("item_collected_port", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item = axi_seq_item::type_id::create("item");
    // ... observe signals and pack into item ...
    // 3. Broadcast the item
    item_collected_port.write(item);
  endtask
endclass
```

**2. The Scoreboard (Listener):**
```systemverilog
// Note: uvm_analysis_imp needs TWO type parameters: Transaction type, and Component type
class axi_scoreboard extends uvm_scoreboard;
  // 1. Declare the implementation export
  uvm_analysis_imp #(axi_seq_item, axi_scoreboard) item_export;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // 2. Create the export
    item_export = new("item_export", this);
  endfunction

  // 3. MUST implement the write function
  virtual function void write(axi_seq_item item);
    `uvm_info("SCB", $sformatf("Received item: %s", item.convert2string()), UVM_LOW)
    // Process the item (e.g., compare)
  endfunction
endclass
```

**3. The Environment (The Connection):**
The environment instantiates both components and connects them in the `connect_phase`.

```systemverilog
class axi_env extends uvm_env;
  axi_agent      agent;
  axi_scoreboard scoreboard;

  // ... build_phase instantiates agent and scoreboard ...

  function void connect_phase(uvm_phase phase);
    // Connect PORT to EXPORT
    agent.monitor.item_collected_port.connect(scoreboard.item_export);
  endfunction
endclass
```

### TLM FIFOs
Sometimes you want a buffer between the monitor and scoreboard. UVM provides `uvm_tlm_analysis_fifo`.
- Monitor writes to the FIFO's `analysis_export`.
- Scoreboard reads from the FIFO using `get()`.