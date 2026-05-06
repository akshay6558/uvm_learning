# Concept 2: TLM Communication in UVM

## What is TLM?
TLM stands for **Transaction Level Modeling**. It's the standard way UVM components communicate with each other, passing transaction objects (like `uvm_sequence_item`) rather than wiggling raw pins or wires.

## Why use TLM?
- **Decoupling:** The sender doesn't need to know who the receiver is, or how many receivers there are.
- **Abstraction:** Pass complex data structures instantly.
- **Reusability:** Standardized interfaces make components easy to plug and play.

---

## 1. The Broadcaster: `uvm_analysis_port`
The `uvm_analysis_port` is the megaphone of UVM. It allows a component (typically a Monitor) to shout out a transaction to anyone who is listening.

- **One-to-Many:** One port can connect to zero, one, or multiple listeners.
- **Non-blocking:** The `write()` call returns immediately. The broadcaster doesn't wait for the listeners.

**Example in Monitor:**
```systemverilog
class axi_monitor extends uvm_monitor;
  // 1. Declare the port
  uvm_analysis_port#(axi_seq_item) ap;

  function void build_phase(uvm_phase phase);
    // 2. Instantiate the port
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item tx = axi_seq_item::type_id::create("tx");
    // ... logic to populate tx from bus ...

    // 3. Broadcast the transaction
    ap.write(tx);
  endtask
endclass
```

---

## 2. The Listener: `uvm_subscriber` and `write()`
If a component wants to listen to an analysis port, it typically extends `uvm_subscriber`.

- `uvm_subscriber` automatically provides a built-in `uvm_analysis_export` named `analysis_export`.
- You **must** implement a pure virtual function called `write()` to define what happens when a transaction arrives.

**Example in Predictor/Coverage Collector:**
```systemverilog
class my_subscriber extends uvm_subscriber#(axi_seq_item);

  // MUST implement this function!
  virtual function void write(axi_seq_item t);
    // This executes immediately every time the monitor calls ap.write()
    uvm_info("SUB", $sformatf("Received trans: Addr=0x%0x", t.addr), UVM_LOW)
  endfunction
endclass
```

---

## 3. Connecting them together
Connections are made in the `connect_phase` of a higher-level component (like the Env or Agent).

```systemverilog
function void connect_phase(uvm_phase phase);
  // Connect the Monitor's port to the Subscriber's export
  agent.monitor.ap.connect(subscriber.analysis_export);
endfunction
```

## Summary
- **Sender:** Has a `uvm_analysis_port`, calls `ap.write(tx)`.
- **Receiver:** Has an `analysis_export` (often via `uvm_subscriber`), implements `function void write(tx)`.
- **Connect:** Done in `connect_phase` via `port.connect(export)`.