# Concept 3: Scoreboards

## What is a Scoreboard?
A scoreboard is the central checking mechanism in a UVM testbench. It compares *expected* behavior against *actual* behavior.

## How it works:
1.  **Expected:** It receives transactions representing what the master *tried* to do (e.g., from the master agent's monitor).
2.  **Actual:** It receives transactions representing how the slave *responded* (e.g., from the slave agent's monitor).
3.  **Compare:** It uses a reference model (like an associative array representing memory) to determine if the actual response matches the expected outcome.

## TLM FIFOs in Scoreboards
Because the master might send transactions faster than the slave responds (or vice versa), the scoreboard needs a way to buffer these transactions until they are ready to be compared.

We use `uvm_tlm_analysis_fifo`:
*   It acts as a buffer.
*   It provides a `get()` method that blocks until a transaction is available.
*   The monitors connect their analysis ports to the analysis exports of these FIFOs in the environment.

## The Basic Loop:
```systemverilog
virtual task run_phase(uvm_phase phase);
  my_trans exp_tx, act_tx;

  forever begin
    // Block until we have ONE expected and ONE actual
    master_fifo.get(exp_tx);
    slave_fifo.get(act_tx);

    // Compare them
    if (act_tx.data == expected_data(exp_tx)) begin
      `uvm_info(...) // Match!
    end else begin
      `uvm_error(...) // Mismatch!
    end
  end
endtask
```
