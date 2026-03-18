# Concept 2: Scoreboarding Basics

## What is a Scoreboard?

A scoreboard is a crucial UVM component (`uvm_scoreboard`) responsible for **checking the correctness of the DUT**. It compares the expected behavior (from a reference model) with the actual behavior observed from the DUT.

### Key Responsibilities:
1. Receive transactions from monitors (via Analysis Ports).
2. Predict the expected outcome (Reference Model).
3. Compare the expected result with the actual DUT result.
4. Report errors if there are mismatches.

## How Transactions Reach the Scoreboard: Analysis Ports

In UVM, monitors don't send data directly to the scoreboard. Instead, they **broadcast** it using a `uvm_analysis_port`. The scoreboard **receives** this data via `uvm_analysis_imp` (implementation ports) or `uvm_tlm_analysis_fifo`s.

*   **Monitor (Sender):** Uses `port.write(transaction)` to broadcast.
*   **Scoreboard (Receiver):** Must implement a `write(transaction)` function (if using `uvm_analysis_imp`) or `get(transaction)` (if using `uvm_tlm_analysis_fifo`).

### Dealing with Multiple Ports
If a scoreboard needs to receive data from multiple monitors (e.g., one on the input interface, one on the output interface), it cannot simply have two `uvm_analysis_imp`s that both call a function named `write()`. UVM provides macros (`` `uvm_analysis_imp_decl` ``) to create uniquely named implementation ports (e.g., `write_in()` and `write_out()`).

Alternatively (and commonly), we use **`uvm_tlm_analysis_fifo`**. The FIFO connects to the monitor's analysis port, automatically stores the incoming transactions, and the scoreboard retrieves them using `fifo.get()`.

## AXI Protocol Challenges in Scoreboarding

AXI is a complex protocol, which makes scoreboarding challenging:

1.  **Independent Channels:** Read address, Read data, Write address, Write data, and Write response are all independent channels.
2.  **Out-of-Order Execution:** Responses might not arrive in the same order the requests were sent (managed via AXI IDs).
3.  **Interleaving:** Write data interleaving (though deprecated in later AXI versions) and read data interleaving mean data chunks from different transactions can be mixed.

**Therefore, an AXI Scoreboard must:**
*   Reconstruct complete transactions from independent channel activities.
*   Maintain internal queues or associative arrays (using transaction IDs as keys) to handle out-of-order responses.

## Example Flow (Simplified Memory Model):

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  // FIFOs to receive data from monitors
  uvm_tlm_analysis_fifo #(axi_seq_item) m_req_fifo; // From request monitor
  uvm_tlm_analysis_fifo #(axi_seq_item) m_rsp_fifo; // From response monitor

  // Reference Model (e.g., Associative array acting as memory)
  bit [31:0] expected_mem [int];

  virtual task run_phase(uvm_phase phase);
    axi_seq_item req, rsp;
    forever begin
      // Wait for a request (e.g., Write)
      m_req_fifo.get(req);

      if (req.write_enable) begin
        // Update reference model
        expected_mem[req.addr] = req.wdata;
      end else begin
        // Wait for corresponding read response
        // In a real AXI scoreboard, this gets complicated due to out-of-order!
        m_rsp_fifo.get(rsp);

        if (expected_mem.exists(req.addr)) begin
          if (expected_mem[req.addr] != rsp.rdata)
            `uvm_error("SCB_FAIL", $sformatf("Mismatch! Addr: %0h Exp: %0h Act: %0h", req.addr, expected_mem[req.addr], rsp.rdata))
        end else begin
          // Read from uninitialized memory
        end
      end
    end
  endtask
endclass
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
