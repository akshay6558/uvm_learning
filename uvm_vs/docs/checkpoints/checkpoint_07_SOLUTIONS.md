# Checkpoint 07: Scoreboarding Basics - Solutions

---

### Question 1: Purpose of a Scoreboard
In your own words, what is the primary purpose of a UVM scoreboard? How does it differ from a monitor?

*Answer:*
A **scoreboard** checks the correctness of the DUT by comparing its actual output (observed by a monitor) against the expected output predicted by a reference model.
A **monitor**, on the other hand, only passively observes the interface signals and converts them into transaction objects (sequence items). It does not know if the transaction is "correct" or "incorrect" according to the design specification; it only knows what happened on the bus.

### Question 2: TLM Connections
A scoreboard needs to receive transactions from monitors. What specific TLM (Transaction Level Modeling) components are typically used to connect a monitor to a scoreboard?

*Answer:*
1.  **Monitor Side:** `uvm_analysis_port`
2.  **Scoreboard Side:** Either `uvm_analysis_imp` (requires a `write()` function) OR a `uvm_tlm_analysis_fifo` (allows using `get()` to retrieve transactions).

### Question 3: The `write()` Function vs FIFOs
Why might a scoreboard designer choose to use a `uvm_tlm_analysis_fifo` instead of directly implementing `write()`?

*Answer:*
A `uvm_tlm_analysis_fifo` provides a buffer. This is useful because:
1.  **Decoupling:** The monitor doesn't block if the scoreboard is busy processing previous transactions.
2.  **Flexibility:** The scoreboard can decide *when* to pull data using `get()` (e.g., waiting for a specific condition) rather than being forced to react immediately when `write()` is called.
3.  **Multiple Interfaces:** If a scoreboard connects to multiple monitors, managing separate `write()` functions requires macros (`uvm_analysis_imp_decl`). Using separate FIFOs (e.g., `req_fifo` and `rsp_fifo`) is often cleaner and easier to manage in a `run_phase` loop.

### Question 4: AXI Protocol Challenges
The AXI protocol introduces specific challenges for scoreboarding compared to simpler protocols. Describe two of these challenges.

*Answer:*
1.  **Independent Channels:** AXI uses five separate channels (AR, R, AW, W, B). A transaction is not a single atomic event; it's spread across multiple channels. The scoreboard must reconstruct the complete transaction from these independent events.
2.  **Out-of-Order Responses:** AXI allows transactions to complete in a different order than they were issued (using IDs). A scoreboard cannot assume that the first request corresponds to the first response. It must use an associative array or queue keyed by the transaction ID to match requests and responses correctly.

### Question 5: Code Analysis
Look at the following pseudo-code for a scoreboard's `run_phase`. Identify at least two potential issues for an AXI-like protocol.

```systemverilog
virtual task run_phase(uvm_phase phase);
  axi_seq_item expected_item, actual_item;

  forever begin
    req_fifo.get(expected_item); // From master monitor (requests)
    rsp_fifo.get(actual_item);   // From slave monitor (responses)

    if (expected_item.wdata != actual_item.rdata) begin
      `uvm_error("SCB_FAIL", "Data mismatch!")
    end
  end
endtask
```

*Answer Issues:*
1.  **Assumes In-Order Delivery:** The code blindly pairs the first request from `req_fifo` with the first response from `rsp_fifo`. In AXI, responses can be out-of-order, so this naive pairing will lead to false mismatches. It needs to match them using an ID or address.
2.  **Ignores Transaction Type:** The code assumes every transaction is a comparison between `wdata` and `rdata`. It doesn't check if the request was a Read or a Write. For a write transaction, `actual_item.rdata` might be meaningless or invalid. It needs logic like `if (!expected_item.write_enable) { compare... }`.
3.  **Missing Reference Model state:** The scoreboard seems to directly compare a request's `wdata` to a response's `rdata`. Unless the DUT simply echoes writes back as reads immediately, this makes no sense. The scoreboard needs a reference model (like an associative array representing memory) to store `wdata` during a Write, and then compare that stored value against `rdata` during a subsequent Read to the same address.
