# Concept 5: Scoreboards and Analysis Ports

## 1. Introduction to Analysis Ports

In UVM, standard TLM ports (like `uvm_put_port` or `uvm_get_port`) are point-to-point and blocking. This means if the receiver is busy, the sender must wait. This is appropriate for the sequence-driver flow.

However, a **Monitor** must passively observe the bus and report what happened. It cannot afford to be blocked by a slow scoreboard, otherwise it might miss the next transaction on the bus!

To solve this, UVM uses **Analysis Ports**.

### Characteristics of Analysis Ports:
1. **Non-blocking:** The `write()` method executes immediately and returns.
2. **Broadcast (1-to-N):** One port can be connected to zero, one, or many receivers.
3. **No return path:** Information flows in one direction only.

## 2. Anatomy of an Analysis Port

### The Sender (Monitor)
Declares and instantiates a `uvm_analysis_port`.

```systemverilog
// Declaration
uvm_analysis_port#(my_transaction) ap;

// Instantiation (in build_phase)
ap = new("ap", this);

// Usage (in run_phase)
ap.write(tx); // Non-blocking!
```

### The Receiver (Scoreboard/Coverage)
Declares an `uvm_analysis_imp` (Implementation) and provides the `write()` function.

```systemverilog
// Declaration
uvm_analysis_imp#(my_transaction, my_scoreboard) imp;

// Instantiation
imp = new("imp", this);

// The mandatory implementation function
function void write(my_transaction tx);
  // Process tx...
endfunction
```

## 3. The Multi-Imp Problem

A Scoreboard usually needs to compare Expected vs Actual. This means it needs to receive data from *two different monitors* (e.g., Master and Slave).

**The Problem:** If a scoreboard has two `uvm_analysis_imp` ports of the same type, how does UVM know which `write()` function to call? SystemVerilog doesn't support function overloading.

**The Solution:** The `uvm_analysis_imp_decl` macro.

This macro creates new, uniquely named port types that map to uniquely named write functions.

```systemverilog
// 1. Declare the macros outside the class
`uvm_analysis_imp_decl(_expected)
`uvm_analysis_imp_decl(_actual)

class my_scoreboard extends uvm_scoreboard;
  // 2. Declare the ports using the new types
  uvm_analysis_imp_expected#(my_tx, my_scoreboard) exp_port;
  uvm_analysis_imp_actual#(my_tx, my_scoreboard) act_port;

  // 3. Implement the specific write functions
  function void write_expected(my_tx tx);
    // Push to queue
  endfunction

  function void write_actual(my_tx tx);
    // Compare with queue
  endfunction
```

## 4. Basic Scoreboard Architecture

A typical checking scoreboard follows this flow:
1. **Expected Path (`write_expected`):** Receives the stimulus/expected behavior. Since actual responses arrive later, it *clones* the transaction and pushes it into a FIFO or Queue.
2. **Actual Path (`write_actual`):** Receives the real response from the DUT. It pops the expected item from the queue and compares them.

> **Crucial Rule:** ALWAYS clone (`$cast(cloned_tx, tx.clone());`) objects before putting them in a queue from a `write()` function. The monitor will likely reuse the same object handle for the next transaction, overwriting your data if you just store the handle!