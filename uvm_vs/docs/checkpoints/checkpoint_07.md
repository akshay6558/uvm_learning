# Checkpoint 07: TLM & Scoreboards

## Theory Questions

1. **What is the primary difference between a `uvm_analysis_port` and a `uvm_analysis_imp`?**
   _Your Answer:_


2. **Why does a scoreboard typically receive data via an analysis port from a monitor instead of from the driver directly?**
   _Your Answer:_


3. **If a monitor broadcasts a transaction using `port.write(req)`, but no components are connected to that port in the environment, what happens?**
   _Your Answer:_


4. **In UVM, what function MUST the component containing the `uvm_analysis_imp` implement?**
   _Your Answer:_


## Code Analysis

Look at the following scoreboard code snippet. There are three bugs. Can you find them?

```systemverilog
class bad_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(bad_scoreboard)

  uvm_analysis_port #(my_tx, bad_scoreboard) my_export;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    my_export = new("my_export", this);
  endfunction

  virtual task write(my_tx t);
    `uvm_info("SCB", "Received a transaction!", UVM_LOW)
  endtask
endclass
```

**Bug 1:**
_Your Answer:_

**Bug 2:**
_Your Answer:_

**Bug 3:**
_Your Answer:_
