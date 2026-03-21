# Concept 6: Scoreboards and Analysis Ports

## What is a Scoreboard?

A scoreboard is a crucial UVM component that verifies the functional correctness of the Design Under Test (DUT).

### Key Responsibilities
1.  **Receive Traffic:** Collects transaction objects from monitors (e.g., both master and slave).
2.  **Predict Expected Behavior:** Calculates what the DUT *should* do based on inputs (e.g., write data).
3.  **Compare Results:** Compares the actual DUT outputs (e.g., read data) against the predicted results.
4.  **Report Errors:** Logs errors and matches, providing a pass/fail summary.

### Why Not Verify in Sequences?
While sequences (like our `axi_mixed_seq.sv`) can do basic `get_response()` checking, scoreboards are necessary because:
- **Separation of Concerns:** Sequences generate traffic; scoreboards verify behavior.
- **System-Level Visibility:** Scoreboards see traffic from *all* interfaces (master, slave, interrupts), whereas a sequence only sees its own responses.
- **Passive Verification:** Scoreboards don't drive the bus; they passively observe, meaning they can run without interfering with stimulus.

---

## What is an Analysis Port (`uvm_analysis_port`)?

An Analysis Port is a specialized UVM mechanism used for broadcasting transactions.

### Key Characteristics
-   **One-to-Many:** One port (e.g., on a monitor) can broadcast to multiple components (e.g., a scoreboard, a coverage collector).
-   **Non-Blocking:** The `write()` method is non-blocking. The monitor calls `write(transaction)`, and execution continues immediately.
-   **No Backpressure:** The scoreboard cannot delay the monitor.

### How it Works
1.  **Publisher (Monitor):** Declares a `uvm_analysis_port`.
2.  **Subscriber (Scoreboard):** Declares a `uvm_analysis_imp` (Implementation Port) and provides a `write()` function.
3.  **Connection (Agent/Env):** The `connect_phase` connects the monitor's port to the scoreboard's imp.

---

## Anatomy of a Scoreboard

```systemverilog
// 1. Extend uvm_scoreboard
class my_scoreboard extends uvm_scoreboard;

  // 2. Declare Analysis Implementation Ports (impr)
  // Need separate ports if receiving different types of transactions or from different sources
  uvm_analysis_imp_master#(axi_seq_item, my_scoreboard) master_export;
  uvm_analysis_imp_slave#(axi_seq_item, my_scoreboard) slave_export;

  // 3. Declare memory/state variables
  bit [31:0] memory [bit[31:0]];

  // 4. Implement the write() functions corresponding to the imps
  // Notice the suffixes matching the port names
  virtual function void write_master(axi_seq_item item);
      // Process master traffic
      if (item.write_enable) begin
          memory[item.addr] = item.data; // Predict memory state
      end
  endfunction

  virtual function void write_slave(axi_seq_item item);
     // Process slave traffic
     if (!item.write_enable) begin
         // Compare read data with predicted memory state
         if (memory[item.addr] == item.data) begin
            `uvm_info("SCOREBOARD", "Match!", UVM_LOW)
         end else begin
            `uvm_error("SCOREBOARD", "Mismatch!")
         end
     end
  endfunction

endclass
```

### Note on `uvm_subscriber`
For a simple scoreboard that only receives from *one* monitor, you can extend `uvm_subscriber#(transaction_type)`. This automatically provides a built-in `analysis_export` and requires you to implement a single `write(transaction_type t)` function. However, most scoreboards need multiple inputs, so extending `uvm_scoreboard` and using `uvm_analysis_imp_decl` macros is more common.

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
