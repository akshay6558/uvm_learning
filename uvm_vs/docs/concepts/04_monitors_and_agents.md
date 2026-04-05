# Concept 4: Monitors and Agents

## UVM Monitor (`uvm_monitor`)

The monitor's job is **strictly passive**. It watches the signals on the virtual interface and translates pin-level activity back into transaction objects (`uvm_sequence_item`).

### Rules for Monitors:
1. **Never drive signals.** A monitor should only read from the interface.
2. **Always use Analysis Ports.** Once a monitor constructs a transaction, it "broadcasts" it using a `uvm_analysis_port`.
3. **Run forever.** Like drivers, monitors usually have a `forever` loop in their `run_phase`.

### Anatomy of a Monitor

```systemverilog
class my_monitor extends uvm_monitor;
  // The port to broadcast transactions
  uvm_analysis_port#(my_seq_item) ap;
  virtual my_if vif;

  function void build_phase(uvm_phase phase);
    // Create the port
    ap = new("ap", this);
    // Get the interface
    uvm_config_db#(virtual my_if)::get(this, "", "vif", vif);
  endfunction

  task run_phase(uvm_phase phase);
    my_seq_item txn;
    forever begin
      // Wait for valid signal
      @(posedge vif.clk iff vif.valid);

      // Create transaction
      txn = my_seq_item::type_id::create("txn");

      // Sample data
      txn.addr = vif.addr;
      txn.data = vif.data;

      // Broadcast it!
      ap.write(txn);
    end
  endtask
endclass
```

---

## UVM Agent (`uvm_agent`)

An agent is a container. It groups together a Sequencer, a Driver, and a Monitor that all deal with the same interface protocol.

### Active vs Passive

Agents have a configuration field called `is_active` of type `uvm_active_passive_enum`.
- **`UVM_ACTIVE`**: The agent drives stimulus. It builds and connects the Sequencer, Driver, AND Monitor.
- **`UVM_PASSIVE`**: The agent only observes. It builds ONLY the Monitor.

Why? If you are verifying a block that sits between two AXI buses, you might actively drive the input bus (Active Agent), but only monitor the output bus (Passive Agent) to check correctness.

### Anatomy of an Agent

```systemverilog
class my_agent extends uvm_agent;
  my_driver    driver;
  my_sequencer sequencer;
  my_monitor   monitor;

  // Analysis port to connect monitor out to the rest of the env
  uvm_analysis_port#(my_seq_item) ap;

  function void build_phase(uvm_phase phase);
    // Always build the monitor
    monitor = my_monitor::type_id::create("monitor", this);

    // Only build driver/sequencer if active
    if (get_is_active() == UVM_ACTIVE) begin
      driver = my_driver::type_id::create("driver", this);
      sequencer = my_sequencer::type_id::create("sequencer", this);
    end
  endfunction

  function void connect_phase(uvm_phase phase);
    // Connect monitor's port to agent's port
    ap = monitor.ap;

    if (get_is_active() == UVM_ACTIVE) begin
      // Connect driver to sequencer
      driver.seq_item_port.connect(sequencer.seq_item_export);
    end
  endfunction
endclass
```
