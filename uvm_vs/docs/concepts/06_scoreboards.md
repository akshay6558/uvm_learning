# Concept 6: Scoreboards

## What is a Scoreboard?

The scoreboard is the component responsible for checking that the DUT (Design Under Test) behaved correctly. It acts as the "judge".

## Core Responsibilities

1. **Receive Data:** Listen to monitors via analysis ports/imps.
2. **Predict:** Determine what the expected output should be (Golden Model).
3. **Compare:** Check if the actual output matches the predicted output.
4. **Report:** Flag errors if mismatches occur.

## Architecture Patterns

### 1. In-Order Checking (FIFO based)
Used when data comes out in the exact same order it went in.

```systemverilog
class fifo_scoreboard extends uvm_scoreboard;
  uvm_tlm_analysis_fifo #(my_txn) expfifo;
  // ...
  function void write_input(my_txn tx);
    // Push predicted output to fifo
    expfifo.write(tx);
  endfunction

  function void write_output(my_txn tx);
    my_txn exp_tx;
    // Pop from fifo and compare
    if(expfifo.try_get(exp_tx)) begin
      if(!tx.compare(exp_tx))
        `uvm_error("SCB", "Mismatch!")
    end
  endfunction
endclass
```

### 2. Out-of-Order Checking (Associative Array based)
Used for protocols like AXI where transactions can complete out of order (identified by an ID).

```systemverilog
class axi_scoreboard extends uvm_scoreboard;
  // Store expected transactions by ID
  my_txn expected_txns[int];

  function void write_request(my_txn tx);
    // Store it
    expected_txns[tx.id] = tx;
  endfunction

  function void write_response(my_txn tx);
    // Look it up
    if(expected_txns.exists(tx.id)) begin
      // Compare data
      if(tx.data != expected_txns[tx.id].data)
         `uvm_error("SCB", "Data mismatch!")
      // Remove it
      expected_txns.delete(tx.id);
    end else begin
      `uvm_error("SCB", "Unexpected response!")
    end
  endfunction
endclass
```

## Ah-ha Moments
- The scoreboard shouldn't access signals directly. It relies entirely on transaction objects passed to it by monitors.
- Good scoreboards report *what* happened, *what* was expected, and *why* they don't match, using `tx.sprint()` or `tx.convert2string()`.
