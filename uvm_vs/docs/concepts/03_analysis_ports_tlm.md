# Concept 3: Analysis Ports and TLM

## What is TLM (Transaction Level Modeling)?

TLM in UVM is a mechanism used for components to communicate using transactions (like `uvm_sequence_item`) rather than pin-level signals. It provides a standard interface for sending and receiving data.

## Analysis Ports vs. Regular Ports

*   **Regular Ports (e.g., `uvm_seq_item_port`):** Usually involve a one-to-one connection (like a Sequencer to a Driver) and often involve handshaking (`get_next_item`, `item_done`).
*   **Analysis Ports (`uvm_analysis_port`):** Used for **broadcasting** (one-to-many). They do not require a handshake. The component writing to the port does not wait for the receiver. This is ideal for passive observation, like Monitors broadcasting to Scoreboards and Subscribers.

## Key Components

### 1. The Broadcaster: `uvm_analysis_port`
Typically instantiated in a Monitor.
```systemverilog
uvm_analysis_port#(my_transaction) my_ap;
// In build_phase:
my_ap = new("my_ap", this);
// In run_phase:
my_ap.write(trans); // Broadcasts to all connected exports
```

### 2. The Receiver: `uvm_analysis_export`
Typically instantiated in a Scoreboard or Subscriber.
```systemverilog
uvm_analysis_export#(my_transaction) my_export;
// In build_phase:
my_export = new("my_export", this);
```

### 3. The Implementation: `uvm_analysis_imp`
The actual code that executes when `write()` is called. `uvm_subscriber` provides a default implementation that requires you to define a `write()` function. Scoreboards often use FIFOs which have their own built-in implementations.

### 4. The Storage: `uvm_tlm_analysis_fifo`
Often used inside Scoreboards to queue incoming transactions asynchronously so the `run_phase` can process them later.
```systemverilog
uvm_tlm_analysis_fifo#(my_transaction) my_fifo;
// Connect export to fifo in connect_phase:
my_export.connect(my_fifo.analysis_export);
// In run_phase:
my_fifo.get(trans); // Blocks until a transaction is available
```

## Connecting them together
Connections are made in the environment's `connect_phase`.
```systemverilog
function void connect_phase(uvm_phase phase);
  monitor.my_ap.connect(scoreboard.my_export);
  monitor.my_ap.connect(subscriber.analysis_export);
endfunction
```
