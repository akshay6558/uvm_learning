# Concept 5: Scoreboards and TLM Basics

## What is a Scoreboard?

A scoreboard is a `uvm_component` that verifies the functional behavior of the DUT. It receives transactions from the testbench environment (usually monitors) and checks that the DUT's output matches the expected output (the reference model or golden model).

### Key Points:
1. Extends `uvm_scoreboard`.
2. Persists throughout the simulation (created in `build_phase`).
3. Relies on Transaction-Level Modeling (TLM) to receive data.
4. Uses Analysis Ports and Exports for communication.

## Transaction-Level Modeling (TLM)

TLM provides a way for UVM components to communicate using transactions (objects) rather than pin-level signals.

### `uvm_analysis_port`
- Used by a component (like a monitor) to **broadcast** transactions.
- Zero or more components can be connected to it.
- Non-blocking: calling `.write(transaction)` returns immediately.

### `uvm_analysis_imp`
- The receiving end of an analysis port.
- Requires implementing a `write()` function to process the incoming transaction.
- Usually, scoreboards have multiple analysis imps (e.g., one for expected data, one for actual data).

### The "Decl Macro" Problem
Since a scoreboard needs to receive data from multiple sources (e.g., master agent and slave agent), it needs multiple `write()` functions. But SystemVerilog doesn't support function overloading.

**Solution:** `uvm_analysis_imp_decl` macros create unique port types that bind to uniquely named write functions (e.g., `write_expected()` and `write_actual()`).

```systemverilog
`uvm_analysis_imp_decl(_expected)
`uvm_analysis_imp_decl(_actual)

class my_scoreboard extends uvm_scoreboard;
  uvm_analysis_imp_expected #(my_trans, my_scoreboard) exp_port;
  uvm_analysis_imp_actual   #(my_trans, my_scoreboard) act_port;
  // ...
  function void write_expected(my_trans t); /* ... */ endfunction
  function void write_actual(my_trans t);   /* ... */ endfunction
endclass
```

### `uvm_tlm_analysis_fifo`
Instead of dealing with `uvm_analysis_imp_decl` macros, a common pattern is to use `uvm_tlm_analysis_fifo`.
- An analysis FIFO has a built-in `analysis_export`.
- You connect the monitor's `analysis_port` to the FIFO's `analysis_export`.
- In the scoreboard's `run_phase`, you use `.get(transaction)` to pull items from the FIFO sequentially.

```systemverilog
// In scoreboard build_phase:
exp_fifo = new("exp_fifo", this);

// In scoreboard run_phase:
forever begin
  exp_fifo.get(exp_trans);
  // process exp_trans
end
```

## Scoreboard Architecture for AXI

For our AXI testbench, the scoreboard needs to:
1. Observe Write Requests (from Master Monitor) -> Store in Memory Model.
2. Observe Read Requests (from Master Monitor).
3. Observe Read Responses (from Master Monitor or Slave Monitor) -> Compare against Memory Model.

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
