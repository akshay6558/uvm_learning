# Concept 02: UVM Analysis Ports and Monitors

## What is a Monitor?
A `uvm_monitor` is a passive component in an agent. Unlike a driver which *drives* signals onto the bus, a monitor purely *observes* the signals. Its job is to reconstruct pin-level activity into meaningful transaction objects (`uvm_sequence_item`) and broadcast them to the rest of the verification environment.

## Key Characteristics of a Monitor
1. **Passive**: Never drives any interface signals.
2. **Protocol Expert**: Must understand the protocol (like AXI) to correctly sample signals at the right time (e.g., when `VALID` and `READY` are high).
3. **Continuous Operation**: Usually runs in an infinite `forever` loop inside the `run_phase`.
4. **Broadcaster**: Uses `uvm_analysis_port` to send transactions to anyone who cares (scoreboards, coverage collectors, etc.).

## UVM Analysis Ports
An analysis port (`uvm_analysis_port`) is a UVM mechanism for broadcasting transactions.
- It operates on a publish/subscribe model.
- The monitor "writes" a transaction to its analysis port.
- Any connected component (like a scoreboard) implements a `write()` function to receive the transaction.
- If no one is connected to the analysis port, writing to it simply does nothing (no errors, no blocking).
- It is strictly non-blocking. The `write()` call finishes immediately.

## Declaring and Instantiating an Analysis Port

```systemverilog
class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  // 1. Declare the analysis port
  uvm_analysis_port #(axi_seq_item) item_collected_port;

  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
    // 2. Instantiate the port in the build_phase or constructor
    item_collected_port = new("item_collected_port", this);
  endfunction
  ...
endclass
```

## Broadcasting Transactions
Inside the `run_phase` of the monitor, after a transaction is successfully assembled from the bus signals, you broadcast it:

```systemverilog
task run_phase(uvm_phase phase);
  axi_seq_item item;
  forever begin
    // ... wait for protocol handshake ...
    // ... sample signals into 'item' ...

    // 3. Broadcast the item
    item_collected_port.write(item);
  end
endtask
```

## Why Analysis Ports?
Why not just pass the handle directly?
Analysis ports decouple components. The monitor doesn't need to know if a scoreboard, a coverage collector, both, or neither are listening. It just shouts "Here is a transaction!" and anyone connected can process it.
