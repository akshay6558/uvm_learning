# Checkpoint 07: Monitors and Analysis Ports

## Instructions
Answer the following questions based on your understanding of UVM Monitors and Analysis Ports. Edit this file directly.

### Q1: What is the primary purpose of a UVM Monitor?
**Your Answer:**
[Type your answer here]

### Q2: How does a monitor differ from a driver?
**Your Answer:**
[Type your answer here]

### Q3: What UVM mechanism does a monitor use to broadcast transactions?
**Your Answer:**
[Type your answer here]

### Q4: True or False: If no component is connected to a monitor's analysis port, calling `write()` on the port will cause a fatal error.
**Your Answer:**
[Type your answer here]

### Q5: Complete the code snippet below to declare and instantiate an analysis port in a monitor.

```systemverilog
class my_monitor extends uvm_monitor;
  // TODO: Declare an analysis port for my_seq_item named 'item_port'


  function new(string name = "my_monitor", uvm_component parent = null);
    super.new(name, parent);
    // TODO: Instantiate 'item_port'

  endfunction
endclass
```
