# Checkpoint 08 Solutions: Scoreboarding and Subscribers

## Solutions

### Q1: What is the primary role of a scoreboard in a UVM environment?
**Answer:** The primary role of a scoreboard is checking. It receives actual transactions from monitors, predicts the expected behavior (using a reference model or logic), and compares the actual versus expected results.

### Q2: How does a scoreboard typically receive transactions from monitors?
**Answer:** Through `uvm_analysis_export` mechanisms connected to `uvm_analysis_imp` (implementations) or `uvm_tlm_analysis_fifo`s.

### Q3: What is the difference between an `uvm_analysis_imp` and a `uvm_tlm_analysis_fifo` in the context of receiving transactions?
**Answer:**
An `uvm_analysis_imp` requires the component to implement a specific `write()` method which runs immediately in the context of the caller.
A `uvm_tlm_analysis_fifo` buffers the transactions. The component can retrieve them asynchronously at its own pace using blocking `get()` calls, typically in its `run_phase`.

### Q4: When a monitor broadcasts an item using `item_port.write(item)`, does it wait for the scoreboard to finish processing the item?
**Answer:** Generally, no. While the `write()` function call executes sequentially, analysis ports are designed to be non-blocking zero-time broadcasts. The `write()` function finishes immediately (unless the scoreboard has specifically implemented a zero-time blocking behavior in its `write()` method, which it shouldn't for true analysis ports).

### Q5: Complete the code below to connect an analysis export from an agent to the scoreboard's export in an environment.

```systemverilog
class my_env extends uvm_env;
  my_agent     agent;
  my_scoreboard scb;
  // ... build phase ...

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO: Connect the agent's monitor port ('item_port' inside agent)
    // to the scoreboard's export named 'scb_export'
    agent.item_port.connect(scb.scb_export);
  endfunction
endclass
```
