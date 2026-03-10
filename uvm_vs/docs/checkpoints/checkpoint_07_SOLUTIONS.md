# Checkpoint 07 Solutions: Monitors and Analysis Ports

## Solutions

### Q1: What is the primary purpose of a UVM Monitor?
**Answer:** A UVM Monitor observes the signals on an interface, translates the pin-level activity back into meaningful transaction objects (sequence items), and broadcasts them to other components (like scoreboards or coverage collectors) for analysis or checking.

### Q2: How does a monitor differ from a driver?
**Answer:** A monitor is completely passive and only reads signals from the interface. It never drives or modifies them. A driver actively drives stimulus onto the interface based on transactions it receives from a sequencer.

### Q3: What UVM mechanism does a monitor use to broadcast transactions?
**Answer:** `uvm_analysis_port`

### Q4: True or False: If no component is connected to a monitor's analysis port, calling `write()` on the port will cause a fatal error.
**Answer:** False. The `uvm_analysis_port` implements a publish/subscribe model. If there are no subscribers (no connections), the `write()` call simply returns immediately without doing anything.

### Q5: Complete the code snippet below to declare and instantiate an analysis port in a monitor.

```systemverilog
class my_monitor extends uvm_monitor;
  // TODO: Declare an analysis port for my_seq_item named 'item_port'
  uvm_analysis_port #(my_seq_item) item_port;

  function new(string name = "my_monitor", uvm_component parent = null);
    super.new(name, parent);
    // TODO: Instantiate 'item_port'
    item_port = new("item_port", this);
  endfunction
endclass
```
