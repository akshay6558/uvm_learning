# Concept 6: Scoreboards

## What is a Scoreboard?

A UVM scoreboard is the central checking component in a testbench. It receives transactions from monitors (both on the input and output sides of the DUT), determines the expected behavior, and compares it against the actual DUT output.

### Key Characteristics:
1.  Extends `uvm_scoreboard`.
2.  Contains TLM analysis exports/imps to receive transactions.
3.  Implements the `write()` function for each incoming TLM connection.
4.  Reports errors using `uvm_error` when mismatches occur.

## TLM Exports and IMPs

While monitors use `uvm_analysis_port` to *send* data, scoreboards must *receive* it.

1.  **`uvm_analysis_imp` (Implementation):** Used when the scoreboard itself implements the `write()` function.
2.  **`uvm_analysis_export`:** Used to route connections down to sub-components (like specific checkers or FIFOs inside the scoreboard).

### Declaring IMPs in a Scoreboard

If a scoreboard receives transactions from two different monitors (e.g., a master and a slave), it cannot just have one `write()` function because SystemVerilog does not support function overloading based on port origin. UVM solves this using `uvm_analysis_imp_decl` macros.

```systemverilog
// 1. Declare custom IMP macros outside the class
`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class my_scoreboard extends uvm_scoreboard;
  // ...
  // 2. Declare the IMPs
  uvm_analysis_imp_master #(my_tx, my_scoreboard) master_imp;
  uvm_analysis_imp_slave  #(my_tx, my_scoreboard) slave_imp;

  // 3. Implement the specific write functions
  virtual function void write_master(my_tx t);
    // Logic for transactions from master monitor
  endfunction

  virtual function void write_slave(my_tx t);
    // Logic for transactions from slave monitor
  endfunction
```

## Scoreboard Architecture Types

### 1. In-Order Checking (Using FIFOs)
Best for simple pipelines where data comes out in the exact order it went in.
- Expected transactions are stored in a queue or FIFO.
- When an actual transaction arrives, it is compared against the front of the queue.

### 2. Out-of-Order Checking
Required when transactions can complete out of order (e.g., AXI with different ID tags).
- Requires associative arrays (dictionaries) using a unique ID as the key.
- Expected transactions are stored by ID.
- When actual transactions arrive, they are looked up by ID and compared.

## UVM Compare Mechanism

Instead of writing `if (a.data != b.data)`, UVM objects have a built-in `.compare()` method if you use the `uvm_field` macros (or implement `do_compare` manually).

```systemverilog
if (!expected_txn.compare(actual_txn)) begin
  `uvm_error("SCOREBOARD", "Mismatch detected!")
end
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
