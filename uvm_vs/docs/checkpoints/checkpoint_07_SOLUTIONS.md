# Checkpoint 7: Scoreboards and Analysis Ports - SOLUTIONS

### Question 1
Why do monitors use `uvm_analysis_port` instead of standard blocking TLM ports (like `uvm_put_port`)?

**Solution:**
Because standard TLM ports are blocking. If a monitor uses a blocking port and the receiving component (like a scoreboard) is busy, the monitor is forced to wait. This is dangerous for a monitor, as it must passively observe the bus in real-time; if it is blocked, it might miss subsequent transactions on the bus. `uvm_analysis_port.write()` is strictly non-blocking. Additionally, analysis ports allow broadcasting to multiple listeners (1-to-N).

### Question 2
You have a scoreboard with two analysis imports of type `uvm_analysis_imp#(axi_seq_item, my_scoreboard)`. When the `write()` function is called, how does the scoreboard know which port the data came from?

**Solution:**
It doesn't! Because SystemVerilog doesn't support function overloading by port handle, if you have two standard `uvm_analysis_imp` ports, they will both call the exact same `write()` function, and the scoreboard will have no way to distinguish the source of the transaction. This is why standard imps cannot be used when multiple ports of the same type are needed in one component.

### Question 3
What is the purpose of the `` `uvm_analysis_imp_decl `` macro? Give an example of how it alters the required implementation function.

**Solution:**
The macro is used to solve the problem described in Question 2. It defines new, distinct analysis imp classes that call uniquely named write functions instead of the default `write()`.
For example, `` `uvm_analysis_imp_decl(_master) `` creates a port type `uvm_analysis_imp_master`. Any port instantiated with this type will invoke the function `write_master(T tx)` inside the component, allowing the component to safely differentiate incoming streams.

### Question 4
Look at the following code snippet inside a scoreboard's `write_expected` function:

```systemverilog
function void write_expected(axi_seq_item req);
  expected_queue.push_back(req);
endfunction
```

What is the critical bug in this implementation? Explain why it will cause problems and how to fix it.

**Solution:**
**Bug:** It pushes the handle `req` directly into the queue without cloning it.
**Why it's a problem:** In UVM, monitors often instantiate an object once and simply update its fields for every new transaction (to save memory). If the scoreboard stores the handle, the monitor will overwrite the data of the stored item during the next transaction. The scoreboard's queue will end up containing multiple pointers all pointing to the exact same object (the latest transaction).
**Fix:** You must clone the object before pushing it.
```systemverilog
function void write_expected(axi_seq_item req);
  axi_seq_item cloned_item;
  $cast(cloned_item, req.clone());
  expected_queue.push_back(cloned_item);
endfunction
```