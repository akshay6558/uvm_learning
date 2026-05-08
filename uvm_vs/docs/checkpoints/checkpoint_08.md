# Checkpoint 8: Scoreboards and Coverage

## Task 1: Scoreboard Concepts

### Question 1: What are the two main types of transactions a Scoreboard typically receives to do its job?
- Your answer:

### Question 2: Why do Scoreboards usually need FIFOs (`uvm_tlm_analysis_fifo`) instead of just implementing the `write()` function directly?
- Your answer:

### Question 3: How do you connect an analysis port from a monitor to a FIFO inside a scoreboard? Write the code snippet.
```systemverilog
// In the connect_phase of your environment:
// monitor.my_ap
// scoreboard.my_export
// Inside scoreboard: my_export is connected to my_fifo.analysis_export

// YOUR CODE HERE

```

---

## Task 2: Coverage Collection

### Question 4: What is the base class specifically designed for collecting coverage in UVM, and what function MUST you implement when extending it?
- Your answer:

### Question 5: Define a simple covergroup.
Assume you have a transaction `axi_seq_item cov_txn` with a 2-bit field `resp`.
Write a covergroup named `cg_resp` that creates bins for:
- "OKAY" (value 0)
- "ERROR" (values 1, 2, or 3)

```systemverilog
class my_subscriber extends uvm_subscriber#(axi_seq_item);
  axi_seq_item cov_txn;

  // YOUR CODE HERE: Define covergroup cg_resp




  function new(string name, uvm_component parent);
    super.new(name, parent);
    cg_resp = new();
  endfunction

  // write function implementation omitted for brevity
endclass
```
