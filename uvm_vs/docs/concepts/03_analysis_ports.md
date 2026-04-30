# Concept 3: TLM Analysis Ports

## What are Analysis Ports?

In UVM, communication between components that are purely for analysis (like passing observed transactions from a monitor to a scoreboard or coverage collector) is handled by **TLM Analysis Ports**.

### The Broadcast Model
Unlike a 1-to-1 handshake (like sequence to driver), analysis ports use a **1-to-many broadcast model**.
- A single monitor can send a transaction.
- Multiple components (e.g., a scoreboard and a coverage subscriber) can receive the exact same transaction simultaneously.
- If no one is listening (no components are connected to the port), the transaction is safely ignored.

## How it works:

### 1. The Sender (Monitor)
The sender uses a `uvm_analysis_port`.

```systemverilog
class my_monitor extends uvm_monitor;
  // Declare the port
  uvm_analysis_port #(my_transaction) item_port;

  function void build_phase(uvm_phase phase);
    // Create the port
    item_port = new("item_port", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_transaction tr;
    // ... observe bus and create transaction ...
    // Broadcast the transaction
    item_port.write(tr);
  endtask
endclass
```

### 2. The Receiver (Scoreboard)
The receiver uses a `uvm_analysis_imp` (Implementation Port). It *must* implement a `write()` function.

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  // Declare the implementation port
  uvm_analysis_imp #(my_transaction, my_scoreboard) item_export;

  function void build_phase(uvm_phase phase);
    item_export = new("item_export", this);
  endfunction

  // MUST implement the write function
  virtual function void write(my_transaction t);
    // Handle the transaction
  endfunction
endclass
```

### 3. The Connection (Environment)
The connection is made in the `connect_phase` of a higher-level component, typically the environment.

```systemverilog
class my_env extends uvm_env;
  my_agent agent;
  my_scoreboard scbd;

  function void connect_phase(uvm_phase phase);
    // connect( export )
    agent.monitor.item_port.connect(scbd.item_export);
  endfunction
endclass
```
