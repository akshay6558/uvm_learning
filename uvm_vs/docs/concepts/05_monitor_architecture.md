# Concept 2: Monitor Architecture

## What is a Monitor?

A **monitor** is a passive UVM component responsible for observing activity on the DUT interface. It samples pin-level signals, groups them into meaningful transaction-level objects (`uvm_sequence_item`), and broadcasts them to the rest of the testbench.

### Key Characteristics:
1. **Passive**: Never drives signals onto the interface. It only reads (`@posedge clk`).
2. **Analysis Port**: Uses a `uvm_analysis_port` to send transactions outwards without knowing who is receiving them.
3. **Always Running**: Its `run_phase` typically contains a `forever` loop that runs continuously.

## Monitor Architecture Diagram

```mermaid
graph TD
    A[DUT Interface Pins] -->|Sample at Clock Edge| B(Monitor run_phase)
    B -->|Create| C[uvm_sequence_item]
    C -->|Populate Fields| D{Is Transaction Complete?}
    D -->|Yes| E(ap.write)
    D -->|No| B
    E --> F[Analysis Port]
    F -.->|Broadcast| G[Scoreboard]
    F -.->|Broadcast| H[Coverage Collector]
```

## Monitor vs Driver

| Feature | Driver | Monitor |
| :--- | :--- | :--- |
| **Action** | Drives signals (Active) | Reads signals (Passive) |
| **Input** | Sequence items from Sequencer | Signals from Virtual Interface |
| **Output** | Signals to Virtual Interface | Sequence items via Analysis Port |
| **Synchronization** | Syncs with Sequencer via `get_next_item`/`item_done` | Syncs with DUT via clock edges |

## How a Monitor Works

1. **Wait for Clock Edge:** The monitor aligns itself with the DUT's clock.
2. **Check for Valid Data:** It waits for specific control signals (e.g., `valid` and `ready` both high in AXI) to indicate a successful handshake.
3. **Sample Data:** It reads the address, data, and control pins at that exact moment.
4. **Construct Item:** It creates a new `uvm_sequence_item` object.
5. **Broadcast:** It calls `ap.write(item)` to send the object through its analysis port.

```systemverilog
// Simple conceptual example
forever begin
  @(posedge vif.clk);
  if (vif.valid && vif.ready) begin
    item = my_item::type_id::create("item");
    item.data = vif.data;
    ap.write(item);
  end
end
```

## The Power of Analysis Ports

An analysis port is like a radio transmitter. The monitor broadcasts the transaction, and it doesn't care if 0, 1, or 100 components are listening. This decouples the monitor from the scoreboard or coverage collector, making the UVM testbench highly modular and scalable.
