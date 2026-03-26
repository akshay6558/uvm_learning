# Concept 2: Monitor Basics & Analysis Ports

## What is a Monitor?

A `uvm_monitor` is a passive component responsible for observing the activity on the bus interface and converting it into transaction-level objects (`uvm_sequence_item`).

### Key Characteristics:
1. **Passive Observation:** It **never** drives signals on the interface. It only reads them (typically using `vif.cb` or directly if sampling appropriately).
2. **Transaction Building:** It reconstructs high-level transactions from pin-level activity.
3. **Broadcasting:** It uses `uvm_analysis_port` to send these transactions to other components (like scoreboards and coverage collectors) without needing to know who is listening.

## The Analysis Port (TLM 1.0)

UVM uses Transaction Level Modeling (TLM) for communication between components. The most common form of communication out of a monitor is the `uvm_analysis_port`.

### Why `uvm_analysis_port`?
- **Decoupling:** The monitor doesn't need to know if a scoreboard, coverage collector, or neither is connected.
- **One-to-Many:** An analysis port can be connected to zero, one, or multiple subscribers (exports).
- **Non-blocking:** The `write()` method does not consume time and returns immediately.

### How it works:

```systemverilog
class my_monitor extends uvm_monitor;
  // 1. Declare the port, parameterized with the transaction type
  uvm_analysis_port #(my_transaction) item_collected_port;

  function void build_phase(uvm_phase phase);
    // 2. Instantiate the port
    item_collected_port = new("item_collected_port", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_transaction tr;
    forever begin
      // 3. Observe the bus and build the transaction 'tr'
      // ...

      // 4. Broadcast the transaction
      item_collected_port.write(tr);
    end
  endtask
endclass
```

## Monitor vs. Driver

| Feature | `uvm_driver` | `uvm_monitor` |
|---------|--------------|---------------|
| **Direction** | Testbench -> Interface | Interface -> Testbench |
| **Action** | Drives signals | Reads signals |
| **Communication** | Gets items from sequencer | Writes items to analysis port |
| **Blocking** | Blocks waiting for sequencer | Non-blocking broadcast (`write()`) |

## Best Practices

1. **Sample on Clock Edges:** Always sample interface signals synchronously (e.g., `@(posedge vif.clk)`).
2. **Deep Copy (Clone):** When broadcasting a transaction, make sure you are sending a complete, isolated copy (or construct a new object for each broadcast). If you reuse the same object handle and modify it later, subscribers might see the modified data unexpectedly.

```systemverilog
  // Good practice: Create new object for each transaction
  tr = my_transaction::type_id::create("tr");
  // Fill tr...
  item_collected_port.write(tr);
```
