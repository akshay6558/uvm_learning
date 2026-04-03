# Concept 2: TLM Communication

## What is TLM?

TLM stands for **Transaction Level Modeling**. It's the standard way UVM components communicate with each other. Instead of wiggling individual wires, components pass complete transaction objects (like `axi_seq_item`) back and forth.

## Why use TLM?

1. **Decoupling:** Components don't need to know about each other, just about the ports they use.
2. **Reusability:** A monitor can connect to any scoreboard or coverage collector without changing the monitor's code.
3. **Abstraction:** Working at the transaction level is much faster to write and simulate than signal-level wiggling.

## Types of TLM Ports

### 1. uvm_analysis_port (The Broadcaster)
- Used by components that *generate* data (e.g., Monitors).
- Can be connected to 0, 1, or many subscribers.
- It's a "fire and forget" broadcast. The monitor sends the transaction and doesn't care who receives it or how long it takes to process.
- **Key method:** `.write(transaction)`

### 2. uvm_analysis_export & uvm_analysis_imp (The Receivers)
- Used by components that *receive* data (e.g., Scoreboards, Coverage collectors, Subscribers).
- `uvm_analysis_export`: Used to route a connection through a component hierarchy.
- `uvm_analysis_imp`: The actual termination point. The component containing the `imp` *must* implement the `write()` function.

## How it works (The Monitor to Scoreboard flow)

1. **Monitor observes signals:** The monitor watches the virtual interface and constructs an `axi_seq_item`.
2. **Monitor broadcasts:** The monitor calls `item_collected_port.write(trans)`.
3. **UVM routes it:** UVM automatically calls the `write()` function in every component connected to that port.
4. **Scoreboard processes:** The scoreboard's `write()` function receives the transaction and uses it for checking.

## Code Example

**In the Broadcaster (Monitor):**
```systemverilog
class my_monitor extends uvm_monitor;
  // 1. Declare the port
  uvm_analysis_port#(my_transaction) ap;

  function void build_phase(uvm_phase phase);
    // 2. Create the port
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_transaction tr = new();
    // ... logic to fill 'tr' from signals ...
    // 3. Broadcast it!
    ap.write(tr);
  endtask
endclass
```

**In the Receiver (Scoreboard):**
```systemverilog
class my_scoreboard extends uvm_scoreboard;
  // 1. Declare the imp port. Notice it takes two types: the transaction type, and the class implementing write()
  uvm_analysis_imp#(my_transaction, my_scoreboard) item_export;

  function void build_phase(uvm_phase phase);
    // 2. Create the imp port
    item_export = new("item_export", this);
  endfunction

  // 3. MUST implement the write function
  virtual function void write(my_transaction tr);
    `uvm_info("SCB", $sformatf("Received transaction: %s", tr.convert2string()), UVM_LOW)
    // Checking logic goes here
  endfunction
endclass
```

**In the Environment (Connecting them):**
```systemverilog
class my_env extends uvm_env;
  my_monitor    mon;
  my_scoreboard scb;

  function void connect_phase(uvm_phase phase);
    // Connect the monitor's port TO the scoreboard's export
    mon.ap.connect(scb.item_export);
  endfunction
endclass
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
