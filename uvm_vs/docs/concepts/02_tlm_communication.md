# Concept 2: TLM Communication in UVM

## What is TLM?

Transaction Level Modeling (TLM) is a standard for passing objects (transactions/sequence items) between different components in a verification environment without them needing to know about each other's implementation details.

### Why use TLM?
1. **Decoupling**: The Monitor doesn't need to know the Scoreboard exists.
2. **Reusability**: Components can be plugged into different environments easily.
3. **Abstraction**: Move from signal-level toggles to high-level objects.

## Key TLM Concepts:

### 1. Analysis Ports (Broadcasters)
Used by components that generate data (like a Monitor) to send it out to anyone listening.
- A component can have one or more analysis ports.
- It broadcasts data using the `write()` method.
- It doesn't care if 0, 1, or 100 components are connected to listen.

```systemverilog
// Declaration in Monitor
uvm_analysis_port #(my_transaction) item_collected_port;

// Creation in build_phase
item_collected_port = new("item_collected_port", this);

// Broadcasting in run_phase
item_collected_port.write(trans_obj);
```

### 2. Analysis Exports and IMPs (Receivers)
Used by components that receive data (like a Scoreboard or Coverage collector).
- `uvm_analysis_imp` (Implementation): The component actually implementing the `write()` function.
- `uvm_analysis_export`: Often used in hierarchical environments to pass a port down to a child component.

```systemverilog
// Declaration in Scoreboard/Coverage
uvm_analysis_imp #(my_transaction, my_scoreboard) item_collected_imp;

// Creation in build_phase
item_collected_imp = new("item_collected_imp", this);

// Required implementation of the write method
virtual function void write(my_transaction t);
  // Process the received transaction 't' here
endfunction
```

### 3. TLM FIFOs (Buffers)
Sometimes a receiving component (like a Scoreboard) needs to store incoming transactions and process them later in its `run_phase` instead of immediately inside the `write()` function.
- `uvm_tlm_analysis_fifo`: Acts as a buffer. It has an analysis export to receive data and standard FIFO methods (`get`, `peek`, `try_get`) to retrieve data.

```systemverilog
// Declaration in Scoreboard
uvm_tlm_analysis_fifo #(my_transaction) expected_fifo;

// Creation in build_phase
expected_fifo = new("expected_fifo", this);

// In run_phase, retrieve data
my_transaction exp_trans;
expected_fifo.get(exp_trans); // Blocks until data is available
```

## Connecting TLM Components

Connections are typically made in the `connect_phase` of a higher-level component (like an Agent or Environment).

```systemverilog
virtual function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);

  // Connect Monitor's port to Scoreboard's implementation/FIFO export
  my_agent.monitor.item_collected_port.connect(my_scoreboard.item_collected_imp);

  // Or connecting to a FIFO:
  // my_agent.monitor.item_collected_port.connect(my_scoreboard.actual_fifo.analysis_export);
endfunction
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
