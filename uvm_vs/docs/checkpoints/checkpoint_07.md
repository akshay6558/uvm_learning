# Checkpoint 7: Monitors and TLM

## Task 1: Understanding Monitors

### Question 1: What is the primary role of a Monitor in a UVM Agent?
- Your answer:

### Question 2: Why should a Monitor be purely passive (never driving signals)?
- Your answer:

### Question 3: How does a Monitor send data to the rest of the testbench?
- Your answer:

---

## Task 2: Analysis Ports

### Question 4: Fill in the comparison between regular ports and analysis ports:

| Feature | `uvm_seq_item_port` | `uvm_analysis_port` |
| :--- | :--- | :--- |
| **Connection Type** | One-to-One | ? |
| **Requires Handshake?** | Yes | ? |
| **Blocks caller?** | Yes (often) | ? |

### Question 5: If nothing is connected to an `uvm_analysis_port`, what happens when you call `.write()`?
- Your answer:

---

## Task 3: Monitor Implementation

Given the following virtual interface signals, write the code inside the monitor's `run_phase` to capture a **read data** phase transaction.
Assume `axi_seq_item` has fields `rdata` and `rresp`.

```systemverilog
// Interface signals:
// vif.rvalid  (Slave is sending valid read data)
// vif.rready  (Master is ready to accept read data)
// vif.rdata   (32-bit data)
// vif.rresp   (2-bit response)

// In your monitor's run_phase:
forever begin
  @(posedge vif.clk);

  // YOUR CODE HERE: Capture the read data phase and broadcast it





end
```
