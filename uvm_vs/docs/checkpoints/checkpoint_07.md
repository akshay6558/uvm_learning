# Checkpoint 7: UVM Monitors

## Task 1: Conceptual Understanding

Answer the following questions:

1.  **What is the primary difference between a UVM Monitor and a UVM Driver in terms of how they interact with the DUT?**
    *   *Your Answer:*

2.  **When should an agent be configured as `UVM_PASSIVE` vs. `UVM_ACTIVE`?**
    *   *Your Answer:*

3.  **What mechanism does a monitor use to send transactions to other components (like a scoreboard)? Explain how it works.**
    *   *Your Answer:*

## Task 2: Code Analysis

Examine the following snippet of a monitor's `run_phase` and identify three potential issues or areas for improvement:

```systemverilog
virtual task run_phase(uvm_phase phase);
  my_transaction req;
  req = my_transaction::type_id::create("req");

  forever begin
    @(posedge vif.clk);
    if (vif.valid) begin
      req.data = vif.data;
      req.addr = vif.addr;
      ap.write(req);
      vif.ack = 1'b1; // Acknowledge receipt
    end
  end
endtask
```

*   **Issue 1:**
*   **Issue 2:**
*   **Issue 3:**

## Verification

Review your answers with the solutions in `checkpoint_07_SOLUTIONS.md`.