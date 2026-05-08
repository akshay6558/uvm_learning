# Concept 4: Scoreboards and Coverage

## The Verification Engine: UVM Scoreboards

A **Scoreboard** is the brain of the verification environment. Its primary job is to determine if the DUT (Device Under Test) behaved correctly. It does this by comparing the *expected* behavior against the *actual* observed behavior.

### How it works:
1.  **Receive Master Requests:** The Scoreboard receives the transaction that was driven into the DUT (e.g., from the Master Agent's Monitor).
2.  **Determine Expected Output:** Based on the input, it uses a reference model (or simple logic) to figure out what the DUT *should* do.
3.  **Receive Slave Responses:** It receives the actual output from the DUT (e.g., from the Slave Agent's Monitor).
4.  **Compare:** It compares the expected output with the actual output and reports `uvm_error` on mismatches or `uvm_info` on matches.

### Key features of `uvm_scoreboard`:
*   Inherits from `uvm_scoreboard` (which inherits from `uvm_component`).
*   Requires Analysis Exports to receive data.
*   Usually requires FIFOs to store incoming data because requests and responses arrive at different times.

---

## Measuring Progress: Functional Coverage

**Functional Coverage** measures *what* features of the design have been exercised by the testbench. It's different from code coverage (which measures what lines of RTL were executed). Functional coverage is user-defined and measures the intent of the verification plan.

### UVM Subscriber
The `uvm_subscriber` is a convenience class specifically designed to receive transactions via an analysis port and perform actions like sampling coverage.

*   It has a built-in `uvm_analysis_imp` named `analysis_export`.
*   You **must** implement a pure virtual function called `write()`.

### SystemVerilog Covergroups
Coverage is defined using `covergroup`.

```systemverilog
class my_subscriber extends uvm_subscriber#(my_transaction);
  my_transaction cov_txn; // Holds the transaction being sampled

  covergroup my_cg;
    // Coverpoints define what to measure
    cp_addr: coverpoint cov_txn.addr {
      bins low_range  = {[0:100]};
      bins high_range = {[101:255]};
    }
    cp_type: coverpoint cov_txn.is_read;

    // Cross coverage measures combinations
    cross cp_addr, cp_type;
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    my_cg = new(); // Instantiate the covergroup
  endfunction

  function void write(my_transaction t);
    cov_txn = t;    // Assign the incoming transaction
    my_cg.sample(); // Tell the covergroup to sample the current values
  endfunction
endclass
```
