# Concept 5: Monitor Architecture

## What is a Monitor?

A monitor is a passive UVM component responsible for observing activity on a bus interface, translating signal-level activity into transaction-level objects, and broadcasting those transactions to other components (like scoreboards or coverage collectors).

### Key Points:
1. Extends `uvm_monitor`.
2. It is a passive component (does not drive signals).
3. Uses a virtual interface to sample signals.
4. Uses an analysis port (`uvm_analysis_port`) to broadcast data.

## The Role of the Analysis Port

A standard `uvm_port` implies a one-to-one connection. A monitor, however, often needs to send data to multiple places (Scoreboard, Coverage Collector, Protocol Checker).

The `uvm_analysis_port` implements a **publish-subscribe** design pattern. The monitor "publishes" transactions, and any number of components can "subscribe" to them. If no one is listening, it safely drops the transaction.

## The Monitor Loop

The core logic of a monitor sits in its `run_phase()`.

```systemverilog
virtual task run_phase(uvm_phase phase);
  forever begin
    // 1. Wait for sampling event (e.g., posedge clk)
    // 2. Check protocol rules (e.g., valid && ready)
    // 3. Create a transaction item
    // 4. Sample interface signals into the item
    // 5. Broadcast: analysis_port.write(item)
  end
endtask
```

## Monitor vs. Driver

| Feature | Driver | Monitor |
| :--- | :--- | :--- |
| **Role** | Active (Drives stimulus) | Passive (Observes activity) |
| **Communication** | Talks to Sequencer (TLM GET) | Broadcasts to Subscribers (TLM Analysis Port) |
| **Interface Usage** | Drives signals (`vif.sig <= val`) | Reads signals (`val = vif.sig`) |
