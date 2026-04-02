# Transaction Level Modeling (TLM) and Scoreboards

## 1. What is TLM?

In UVM, **Transaction Level Modeling (TLM)** is the standard way components communicate with each other. Instead of toggling individual wires (like `valid`, `ready`, `data`), UVM components pass entire objects (Transactions / Sequence Items) around.

TLM allows us to decouple the generation and checking of data from the actual pin-level timing of the bus.

## 2. Analysis Ports vs. Blocking/Non-Blocking Ports

There are two main paradigms for passing data in UVM:

### A. The Control Flow (Get/Put)
- Used between Sequencer and Driver (`get_next_item()`).
- These are often **blocking**. The driver *must* wait for a transaction to be available, and the sequencer *must* wait for the driver to finish it.
- One-to-one connection.

### B. The Data Flow (Analysis Ports)
- Used for broadcasting data (e.g., from a Monitor to a Scoreboard or Coverage Collector).
- These are **non-blocking** (fire-and-forget).
- **One-to-many connection** (like a radio tower). A monitor broadcasts the transaction, and 0, 1, or 100 components can listen to it.

## 3. The Monitor-Scoreboard Connection

When a monitor sees a complete transaction on the bus (e.g., an AXI write completes), it writes that transaction to its **analysis port**:

```systemverilog
// Inside the Monitor
uvm_analysis_port #(axi_seq_item) item_collected_port;

task run_phase(uvm_phase phase);
  // ... sniff the bus ...
  // When transaction is complete:
  item_collected_port.write(cloned_item);
endtask
```

The Scoreboard needs an **analysis export** (specifically an implementation port, `uvm_analysis_imp`) to receive it:

```systemverilog
// Inside the Scoreboard
uvm_analysis_imp #(axi_seq_item, my_scoreboard) master_export;

// The scoreboard MUST implement a function named "write"
virtual function void write(axi_seq_item item);
  // Process the received item
endfunction
```

## 4. Solving the "Multiple Ports" Problem

A typical scoreboard needs to receive data from *multiple* sources. For example, in an AXI system, we need to know what the Master sent (the request) and what the Slave sent back (the response).

If we just use `uvm_analysis_imp`, the UVM framework expects a single function named `write()`. If we have two ports, we can't have two functions named `write()` in SystemVerilog!

**The Solution:** The `_decl` macro.

UVM provides macros to declare custom analysis implementation ports that map to differently named write functions.

```systemverilog
// Declare the macros OUTSIDE the class
`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class axi_scoreboard extends uvm_scoreboard;

  // Create ports using the macros
  uvm_analysis_imp_master #(axi_seq_item, axi_scoreboard) master_export;
  uvm_analysis_imp_slave  #(axi_seq_item, axi_scoreboard) slave_export;

  // Now we can have two different write functions!
  virtual function void write_master(axi_seq_item item);
    // Handle master transactions
  endfunction

  virtual function void write_slave(axi_seq_item item);
    // Handle slave responses
  endfunction

endclass
```

## 5. Scoreboard Architecture: The "Predictor-Comparator" Model

A standard UVM scoreboard does two things:

1. **Predictor:** When it receives a request from the master, it predicts what the DUT *should* do.
   - *Example:* If the master writes `0xDEADBEEF` to address `0x100`, the scoreboard updates its own internal memory array. It predicts the slave will respond with `OKAY` (`bresp = 0`).
2. **Comparator:** When it receives the response from the slave/DUT, it compares the actual response against the predicted response.
   - *Example:* The slave returns `bresp = 0`. The comparator checks this against its prediction and reports a pass. Later, the master reads `0x100`. The slave returns `rdata = 0xDEADBEEF`. The comparator checks this against its internal memory and reports a pass.

### Internal Memory Model (Associative Array)
A common way to model a memory in SystemVerilog is an associative array:

```systemverilog
// Address is the index (32-bit int), Data is the value (32-bit int)
int memory_model [int];

// Writing
memory_model[32'h0100] = 32'hDEADBEEF;

// Reading
if (memory_model.exists(32'h0100))
  read_val = memory_model[32'h0100];
```
