# Concept 2: Monitors and TLM (Transaction Level Modeling)

## What is a Monitor?

A `uvm_monitor` is a **passive component** that observes the pin-level activity on the interface and converts it into higher-level transactions (sequence items).

### Key Points:
1. Extends `uvm_monitor`
2. **Never drives** signals; only reads them.
3. Contains an infinite loop in `run_phase` to constantly observe the bus.
4. Uses TLM (Transaction Level Modeling) to broadcast observed transactions.

## Driver vs Monitor

| Feature | `uvm_driver` | `uvm_monitor` |
|---------|-------------|---------------|
| **Role** | Converts transactions to pin wiggles | Converts pin wiggles to transactions |
| **Activity** | Active (Drives bus) | Passive (Observes bus) |
| **Connection** | To Sequencer (`seq_item_port`) | To Scoreboard/Coverage (`uvm_analysis_port`) |
| **Direction** | Downstream (Testbench -> DUT) | Upstream (DUT -> Testbench) |

## What is TLM (Transaction Level Modeling)?

TLM is a standard way for UVM components to communicate without knowing the exact hierarchical paths of other components. It uses a **Producer-Consumer** model.

In UVM, the most common TLM connection is the **Analysis Port**, which implements a publish-subscribe (broadcast) pattern.

### 1. Analysis Port (The Broadcaster)
- Used by components (like monitors) that produce transactions.
- Has a `write()` method.
- **Non-blocking**: The broadcaster doesn't wait for the receiver to finish processing.
- Can connect to 0, 1, or many receivers.

```systemverilog
class my_monitor extends uvm_monitor;
  // Declare the port
  uvm_analysis_port#(my_item) ap;

  function void build_phase(uvm_phase phase);
    // Create the port
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_item txn;
    forever begin
      // Observe bus, construct txn...
      ap.write(txn); // Broadcast the transaction
    end
  endtask
endclass
```

### 2. Analysis Export / Imp (The Receiver)
- Used by components (like scoreboards or coverage collectors) that consume transactions.
- Receiver *must* implement the `write()` function.

## Monitor Lifecycle for AXI:

```
1. Wait for reset to complete.
2. Loop forever:
3.   Wait for a valid transaction (e.g., handshake AWVALID && AWREADY).
4.   Sample the signals (addr, wdata, etc.).
5.   Pack into a `axi_seq_item`.
6.   Call `ap.write(txn)` to broadcast it.
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
