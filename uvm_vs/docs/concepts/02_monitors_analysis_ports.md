# Concept 2: Monitors & Analysis Ports

## What is a Monitor?

A **monitor** is a passive component in the UVM testbench. Its job is to observe the signals on the interface and construct transactions (like `axi_seq_item`) from that pin-level activity, *without* driving any signals or altering the state of the bus.

### Key Points:
1. Extends `uvm_monitor`.
2. Typically contains a virtual interface to observe signals.
3. Contains an **Analysis Port** to broadcast captured transactions.
4. Used for coverage collection, scoreboarding, and logging.

## Monitors vs. Drivers

| Feature | `uvm_driver` | `uvm_monitor` |
|---------|-------------|---------------|
| **Role** | Active: Drives stimulus to DUT | Passive: Observes DUT behavior |
| **Input** | Receives items from Sequencer (`seq_item_port`) | Observes physical interface (`vif`) |
| **Output** | Wiggles pins on interface | Broadcasts items via `uvm_analysis_port` |

## What is an Analysis Port?

An `uvm_analysis_port` acts as a broadcaster (like a publisher in a publish/subscribe model).

When the monitor fully captures a transaction, it calls the `write()` method on its analysis port. Any component (like a scoreboard) that has connected its **Analysis Export** to this port will automatically have its own `write()` method executed, receiving the transaction.

### Example:
```systemverilog
// In Monitor
item_collected_port.write(captured_item);
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
