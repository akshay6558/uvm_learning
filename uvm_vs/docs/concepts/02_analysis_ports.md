# Concept 2: TLM Analysis Ports

## What is a UVM Analysis Port?

A **TLM (Transaction Level Modeling) Analysis Port** provides a non-blocking broadcasting mechanism for sending transactions from one component (e.g., a Monitor) to zero or more subscribers (e.g., Scoreboards, Coverage Collectors).

### Key Characteristics:
1. **Non-blocking:** The `write()` method executes immediately in zero time. The broadcasting component does not wait for subscribers.
2. **One-to-Many:** An analysis port can be connected to multiple analysis exports simultaneously.
3. **Pass-by-reference:** The object is passed by reference, meaning subscribers should avoid modifying the received transaction. Usually, a `clone()` is created if modification is needed.
4. **Zero-subscriber Support:** If an analysis port is unconnected, calling `write()` safely does nothing.

## Analysis Ports vs. Blocking Ports

| Feature | `uvm_analysis_port` | `uvm_blocking_put_port` |
|---------|---------------------|--------------------------|
| **Blocking Behavior** | Non-blocking (`write()`) | Blocking (`put()`) |
| **Connectivity** | One-to-many (broadcast) | One-to-one |
| **Required Connection** | Optional (can have zero) | Mandatory |
| **Typical Use Case** | Monitors broadcasting | Driver-Sequencer handshake |

## Component Roles

### Broadcaster (Monitor)
- Instantiates `uvm_analysis_port#(T)`.
- Calls `ap.write(transaction)` when a complete transaction is collected.

### Subscriber (Scoreboard/Coverage)
- Instantiates `uvm_analysis_imp#(T, subscriber_type)`.
- Must implement the `write(T transaction)` method to handle incoming data.

### Integrator (Environment)
- Connects them in the `connect_phase`:
  `monitor.ap.connect(scoreboard.export);`

## Example Flow:

```systemverilog
// In Monitor:
uvm_analysis_port#(axi_seq_item) item_collected_port;
// ...
item_collected_port.write(cloned_item); // Broadcast to all connected exports

// In Scoreboard (Subscriber):
uvm_analysis_imp#(axi_seq_item, axi_scoreboard) item_collected_export;
// ...
virtual function void write(axi_seq_item item);
  // Compare or Predict based on the received item
endfunction

// In Environment:
function void connect_phase(uvm_phase phase);
  agent.monitor.item_collected_port.connect(scoreboard.item_collected_export);
endfunction
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
