# Concept 2: Scoreboarding Basics

## What is a Scoreboard?

A scoreboard is a **UVM component responsible for checking data integrity**. It observes transactions entering and leaving the Design Under Test (DUT) and verifies that the DUT behaves correctly according to the specification.

### Key Points:
1. Extends `uvm_scoreboard`.
2. Built during the `build_phase`.
3. Passive component (does not drive signals).
4. Uses TLM (Transaction Level Modeling) Analysis Exports to receive data.

## Scoreboard Architecture

A typical scoreboard needs at least two inputs:
1. **Expected Data:** Usually comes from a master monitor or a predictor model.
2. **Actual Data:** Comes from a slave monitor or the DUT output.

The scoreboard stores expected data and compares it against actual data as it arrives.

## TLM Analysis Ports vs. Exports

To receive data, a scoreboard uses `uvm_analysis_imp` (Implementation) ports, which are connected to `uvm_analysis_port` on monitors.

```
Monitor (Analysis Port)  ---->  (Analysis Export/Imp) Scoreboard
```

Because a scoreboard might receive data from multiple sources (e.g., a master and a slave), UVM provides `uvm_analysis_decl` macros to create uniquely named `write` functions for different inputs.

```systemverilog
`uvm_analysis_imp_decl(_master)
`uvm_analysis_imp_decl(_slave)

class my_scoreboard extends uvm_scoreboard;
  uvm_analysis_imp_master#(my_item, my_scoreboard) master_export;
  uvm_analysis_imp_slave#(my_item, my_scoreboard) slave_export;

  // Implementation of write_master
  virtual function void write_master(my_item item);
    // Store expected data
  endfunction

  // Implementation of write_slave
  virtual function void write_slave(my_item item);
    // Compare actual data
  endfunction
endclass
```

## Storing Data

To store expected transactions, scoreboards commonly use:
1. **Queues:** Good for simple, ordered, FIFO-like comparisons.
2. **Associative Arrays:** Essential for protocols like AXI where transactions can complete out-of-order, or when storing memory contents by address.

### Example using Associative Array for AXI:

```systemverilog
// Store expected write data by address
logic [31:0] expected_mem [logic[31:0]];

function void write_master(axi_seq_item item);
  if (item.write_enable) begin
    expected_mem[item.addr] = item.wdata;
  end
endfunction

function void write_slave(axi_seq_item item);
  if (!item.write_enable) begin // It's a read
    if (expected_mem.exists(item.addr)) begin
      if (expected_mem[item.addr] == item.rdata)
        `uvm_info("PASS", "Data match!", UVM_LOW)
      else
        `uvm_error("FAIL", "Data mismatch!")
    end
  end
endfunction
```

## Checking vs Coverage

- **Scoreboard (Checking):** Did the DUT produce the *correct* answer?
- **Coverage (Subscriber):** Did we test all the *scenarios* we wanted to test?

Scoreboards tell you if your design is broken. Coverage tells you when you're done testing.
