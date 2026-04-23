# Concept 3: Scoreboard Design

## What is a Scoreboard?

A scoreboard (`uvm_scoreboard`) is the central verification component responsible for determining if the DUT (Device Under Test) is behaving correctly. It acts as the "judge" of the testbench.

### Key Characteristics:
1. **Evaluator:** It compares the actual output from the DUT against expected output.
2. **Predictor:** It often contains or works with a reference model to predict what the output *should* be.
3. **Data Gatherer:** It receives transactions from monitors via analysis ports.
4. **Error Reporter:** It flags mismatches using `uvm_error` or `uvm_fatal`.

## Anatomy of a Scoreboard

### 1. Analysis Exports / Implementations
Scoreboards receive data. They define `uvm_analysis_imp` (implementation) ports to provide the `write()` function that monitors call.

```systemverilog
// Declaring an analysis implementation port
`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class my_scoreboard extends uvm_scoreboard;
  uvm_analysis_imp_master #(axi_seq_item, my_scoreboard) master_export;
  uvm_analysis_imp_slave  #(axi_seq_item, my_scoreboard) slave_export;
  // ...
```
*Note: The `_decl` macros are used when a component needs multiple analysis implementations receiving the same transaction type, to distinguish the `write` functions.*

### 2. The `write()` Functions
These functions are called automatically whenever a connected monitor calls `ap.write()`.

```systemverilog
// Implementations for the decl macros above
function void write_master(axi_seq_item t);
  // Process transaction observed on master interface
endfunction

function void write_slave(axi_seq_item t);
  // Process transaction observed on slave interface
endfunction
```

### 3. Data Structures (The Memory/Model)
Scoreboards need a way to store state or expected values. This could be a queue, an associative array, or a full reference model class.

```systemverilog
// Example: A simple memory model using an associative array
bit [31:0] expected_mem [int];
```

## Common Architecture Patterns

### 1. The Queue/FIFO Method (In-Order)
- Used when data in = data out, in the exact same order (e.g., a simple FIFO or pipeline).
- Input monitor writes to an expected queue.
- Output monitor pops from the expected queue and compares.

### 2. The Reference Model / Memory Map Method (Out-of-Order / State-based)
- Used for complex systems like memory controllers or processors.
- **On Write:** Update the internal reference model (e.g., `expected_mem[addr] = data`).
- **On Read:** Check the internal model. Compare the read data against the stored `expected_mem[addr]`. If the address wasn't written to, perhaps check against a default state.

## Example: Simple Memory Scoreboard Logic

```systemverilog
function void write_master(axi_seq_item t);
  if (t.write_enable) begin
    // It's a write: Update our internal model
    expected_mem[t.addr] = t.wdata;
    `uvm_info("SCBD", $sformatf("Stored data %0h at addr %0h", t.wdata, t.addr), UVM_HIGH)
  end else begin
    // It's a read: Compare against our internal model
    if (expected_mem.exists(t.addr)) begin
      if (t.rdata !== expected_mem[t.addr]) begin
        `uvm_error("SCBD_FAIL", $sformatf("Addr %0h: Expected %0h, Got %0h",
                                          t.addr, expected_mem[t.addr], t.rdata))
      end else begin
        `uvm_info("SCBD_PASS", $sformatf("Read match at addr %0h: %0h", t.addr, t.rdata), UVM_HIGH)
      end
    end else begin
      `uvm_warning("SCBD_UNINIT", $sformatf("Read from uninitialized addr %0h", t.addr))
    end
  end
endfunction
```

## Best Practices
1. **No Delays:** Scoreboard `write` functions are functions, not tasks. They execute in zero simulation time.
2. **Clear Reporting:** Use descriptive error messages indicating the exact mismatch (expected vs. actual).
3. **Decoupled:** Scoreboards should rely on monitors, not drivers or sequences, for information to ensure true end-to-end verification.