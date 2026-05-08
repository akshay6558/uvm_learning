# Checkpoint 8 Solutions: Scoreboards and Coverage

## Task 1: Scoreboard Concepts

### Question 1: What are the two main types of transactions a Scoreboard typically receives to do its job?
- **Answer:** It receives the **Expected** transaction (usually the stimulus sent to the DUT, from a Master Monitor) and the **Actual** transaction (the response coming out of the DUT, from a Slave Monitor).

### Question 2: Why do Scoreboards usually need FIFOs (`uvm_tlm_analysis_fifo`) instead of just implementing the `write()` function directly?
- **Answer:** Because requests and responses arrive at different times (asynchronously). The scoreboard needs to store the expected transaction until the corresponding actual response arrives from the DUT so they can be compared. FIFOs queue these transactions safely.

### Question 3: How do you connect an analysis port from a monitor to a FIFO inside a scoreboard? Write the code snippet.
```systemverilog
// In the connect_phase of your environment:
monitor.my_ap.connect(scoreboard.my_export);
```

---

## Task 2: Coverage Collection

### Question 4: What is the base class specifically designed for collecting coverage in UVM, and what function MUST you implement when extending it?
- **Answer:** The base class is `uvm_subscriber`. You MUST implement the pure virtual `write(T t)` function.

### Question 5: Define a simple covergroup.

```systemverilog
class my_subscriber extends uvm_subscriber#(axi_seq_item);
  axi_seq_item cov_txn;

  // Covergroup definition
  covergroup cg_resp;
    cp_response: coverpoint cov_txn.resp {
      bins OKAY  = {0};
      bins ERROR = {1, 2, 3};
    }
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    cg_resp = new();
  endfunction

  // write function implementation omitted for brevity
endclass
```
