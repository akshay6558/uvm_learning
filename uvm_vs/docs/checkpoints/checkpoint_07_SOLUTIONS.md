# Checkpoint 7 Solutions

## Task 1: Monitor Basics

### Question 1: What is the primary difference between a driver and a monitor?
- **Answer**: A driver translates transaction objects into pin-level stimulus and drives the DUT. A monitor passively observes pin-level activity on the DUT interface and translates it back into transaction objects.

### Question 2: Why should a monitor NEVER use assignments like `vif.valid <= 1'b1;`?
- **Answer**: A monitor is a passive component designed only to observe. Driving signals can interfere with the driver or DUT, causing multiple drivers on the same net or altering the behavior being tested.

### Question 3: What UVM TLM construct is used by monitors to broadcast transactions?
- **Answer**: `uvm_analysis_port`

---

## Task 2: Implementing a Monitor

```systemverilog
class my_axi_monitor extends uvm_monitor;
  `uvm_component_utils(my_axi_monitor)

  // 1. Declare the virtual interface
  virtual axi_if vif; // <---

  // 2. Declare the analysis port (broadcasts axi_seq_item)
  uvm_analysis_port #(axi_seq_item) ap; // <---

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // 3. Instantiate the analysis port
    ap = new("ap", this); // <---
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // 4. Get the virtual interface from the config DB
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif)) // <---
      `uvm_fatal("NOVIF", "Virtual interface not set")
  endfunction

  virtual task run_phase(uvm_phase phase);
    axi_seq_item tr;
    forever begin
      // Wait for valid handshake (valid AND ready)
      @(posedge vif.clk);
      if (vif.valid && vif.ready) begin
        // 5. Create a transaction
        tr = axi_seq_item::type_id::create("tr"); // <---

        // 6. Sample signals
        tr.addr = vif.addr;
        tr.data = vif.data;

        // 7. Broadcast the transaction
        ap.write(tr); // <---
      end
    end
  endtask
endclass
```

---

## Task 3: Analysis Ports vs Exports

| Feature | `uvm_analysis_port` | `uvm_analysis_imp` |
|---------|---------------------|--------------------|
| Who instantiates it? | Monitor | **Scoreboard / Coverage Collector** |
| What method does it call? | `write()` | **Requires the user to implement `write()`** |
| Must the component implement `write()`? | No | **Yes** |

---

## Scenario Questions

### Scenario 1: Missing Subscriber
**Answer**: It continues running normally. The `uvm_analysis_port` implements a publish/subscribe model. If there are no subscribers, the `write()` call simply does nothing. It does not block or error out.

### Scenario 2: Active vs Passive Agents
**Answer**: Only the Monitor is created. The Sequencer and Driver are not created.
