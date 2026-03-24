# SystemVerilog Functional Coverage

Functional coverage measures how much of the design's *intended functionality* has been exercised by the testbench. It helps answer the question: "Are we done testing?" Coverage ensures that all critical states, transitions, and interactions have occurred.

## 1. The Coverage Model

A functional coverage model uses `covergroups` to define what should be tracked. A `covergroup` can contain multiple `coverpoints` and `crosses`.

- **Covergroup:** A container that encapsulates the coverage definitions and is instantiated as an object. It defines a sampling event (when to collect data).
- **Coverpoint:** Specifies an individual variable or expression to track.
- **Bin:** A specific value or range of values within a coverpoint. By default, SystemVerilog creates automatic bins for a variable, but you can define custom ones.

```systemverilog
// Assume this is inside a monitor component
class monitor;
  bit [3:0] address;
  bit       write_enable;

  // 1. Define Covergroup
  covergroup cg_axi @(posedge clk);
    // This defines the sampling event: collect data on positive edge of clk

    // 2. Coverpoint for a variable
    cp_addr: coverpoint address {
      // 3. Define Bins manually
      bins low_addr  = {[0:3]};   // 0, 1, 2, 3
      bins mid_addr  = {[4:11]};
      bins high_addr = {[12:15]};
      // Ignore specific values
      ignore_bins invalid = {15};
    }

    cp_wr_en: coverpoint write_enable {
      bins read  = {0};
      bins write = {1};
    }

    // 4. Cross Coverage: Track combinations of variables
    cross_addr_we: cross cp_addr, cp_wr_en;
    // This generates bins for (low_addr, read), (low_addr, write), etc.
  endgroup

  function new();
    // 5. Instantiate Covergroup
    cg_axi = new();
  endfunction
endclass
```

## 2. Sampling Methods

Coverage data is collected when the `covergroup` is sampled.

- **Event-Based Sampling:** The covergroup declaration includes an `@(event)`. Every time the event occurs, the group samples data. (e.g., `covergroup cg @(posedge clk);`)
- **Explicit Sampling:** The covergroup does *not* include an event. You must manually call its `.sample()` method in your code when relevant data is available (like when a transaction completes in a monitor).

```systemverilog
class monitor;
  Transaction txn;

  // No event specified
  covergroup cg_txn;
    cp_op: coverpoint txn.opcode;
  endgroup

  function new();
    cg_txn = new();
  endfunction

  // Call sample explicitly when data is ready
  task collect_data();
    forever begin
      // Wait for a transaction...
      // Receive transaction into txn variable...
      cg_txn.sample();
    end
  endtask
endclass
```

## Visualization: Coverage Structure

```mermaid
graph TD
    A[Covergroup Object] --> B(Sampling Event / sample())

    A --> C[Coverpoint 1]
    C --> B11(Bin A)
    C --> B12(Bin B)
    C --> B13(Bin C)

    A --> D[Coverpoint 2]
    D --> B21(Bin X)
    D --> B22(Bin Y)

    A --> E[Cross Coverage]
    C -.-> E
    D -.-> E
    E --> BX11(Bin A-X)
    E --> BX12(Bin A-Y)
    E --> BX21(...)
```
