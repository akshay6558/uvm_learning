# Concept 5: Monitors and Analysis Ports

## What is a Monitor?

A UVM monitor is a **passive component** that observes the activity on a physical interface and translates pin-level activity into transaction-level objects (`uvm_sequence_item`).

### Key Characteristics:
1. Extends `uvm_monitor` (which extends `uvm_component`).
2. **Passive**: It never drives signals on the interface; it only samples them.
3. Contains a virtual interface handle to observe the DUT signals.
4. Uses **Analysis Ports** to broadcast observed transactions to other components (like scoreboards or coverage collectors).

## What is an Analysis Port?

An analysis port (`uvm_analysis_port`) is a UVM TLM (Transaction Level Modeling) mechanism used for one-to-many communication.

### Key Characteristics:
1. **Publish/Subscribe Model**: The monitor "publishes" transactions, and any number of components can "subscribe" to receive them.
2. **Non-Blocking**: The `write()` method used to send transactions does not consume time and cannot block the monitor.
3. The subscriber must implement a `write()` function to process the incoming transaction.

## Basic Monitor Structure:

```systemverilog
class my_monitor extends uvm_monitor;
  `uvm_component_utils(my_monitor)

  // Virtual interface handle
  virtual my_if vif;

  // Analysis port to broadcast transactions
  uvm_analysis_port #(my_transaction) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    ap = new("ap", this); // Instantiate the analysis port
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Get virtual interface from config_db
    if (!uvm_config_db#(virtual my_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "Virtual interface not found")
    end
  endfunction

  virtual task run_phase(uvm_phase phase);
    my_transaction tr;
    forever begin
      // Wait for interface events (e.g., posedge clk, valid signals)
      // ... observe signals ...

      // Create a new transaction object
      tr = my_transaction::type_id::create("tr");

      // Populate transaction fields from sampled signals
      tr.addr = vif.addr;
      tr.data = vif.data;

      // Broadcast the transaction
      ap.write(tr);
    end
  endtask
endclass
```

## Why do we need a separate Monitor?
You might wonder why the driver doesn't just send the transaction to the scoreboard.
1. **Reusability**: Passive agents (monitor-only) can be reused in environments where we only need to observe traffic (e.g., higher-level integration tests).
2. **Accuracy**: The driver knows what it *wants* to drive, but the monitor observes what *actually* happened on the bus. This is crucial for catching timing or collision errors.
