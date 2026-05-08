# Checkpoint 7 Solutions: Monitors and TLM

## Task 1: Understanding Monitors

### Question 1: What is the primary role of a Monitor in a UVM Agent?
- **Answer:** The primary role of a monitor is to observe pin-level activity on the virtual interface, convert it back into transaction-level objects (like `uvm_sequence_item`), and broadcast those transactions to other components (like scoreboards and coverage collectors) via an analysis port.

### Question 2: Why should a Monitor be purely passive (never driving signals)?
- **Answer:** Monitors must be passive to accurately reflect what is actually happening on the bus. If a monitor modifies the bus, it is no longer an observer but an actor, which breaks the separation of concerns. Additionally, a passive monitor allows the exact same component to be used in both active agents (which drive) and passive agents (which only observe).

### Question 3: How does a Monitor send data to the rest of the testbench?
- **Answer:** It uses a `uvm_analysis_port` and calls the `.write(transaction)` method.

---

## Task 2: Analysis Ports

### Question 4: Fill in the comparison between regular ports and analysis ports:

| Feature | `uvm_seq_item_port` | `uvm_analysis_port` |
| :--- | :--- | :--- |
| **Connection Type** | One-to-One | **One-to-Many (Broadcast)** |
| **Requires Handshake?** | Yes | **No** |
| **Blocks caller?** | Yes (often) | **No** |

### Question 5: If nothing is connected to an `uvm_analysis_port`, what happens when you call `.write()`?
- **Answer:** Nothing happens. The `write()` function simply returns immediately without any errors. This makes analysis ports very flexible, as the monitor doesn't need to know who is listening.

---

## Task 3: Monitor Implementation

```systemverilog
// In your monitor's run_phase:
forever begin
  @(posedge vif.clk);

  // Wait for valid handshake on the read channel
  if (vif.rvalid && vif.rready) begin
    // Create a new transaction item
    axi_seq_item captured_item = axi_seq_item::type_id::create("captured_item");

    // Capture the data
    captured_item.rdata = vif.rdata;
    captured_item.rresp = vif.rresp;
    captured_item.write_enable = 1'b0; // Indicate this is a read

    // Broadcast via analysis port
    item_port.write(captured_item);
  end
end
```
