# Concept 7: Assertions and Functional Coverage

SystemVerilog provides built-in mechanisms to verify that specific design behaviors hold true (Assertions) and to measure what parts of the design intent have been tested (Functional Coverage).

## SystemVerilog Assertions (SVA)

Assertions are checks placed in the code to ensure the design behaves as expected over time.

### Immediate Assertions
Simple checks evaluated immediately, like an `if` statement. Usually placed in procedural blocks (e.g., functions, tasks, `always` blocks).
```systemverilog
assert (data_out != 0) else $error("Data out is zero!");
```

### Concurrent Assertions
Evaluated continuously over clock cycles. They describe temporal behaviors (sequences of events). Used extensively in protocols like AXI.

```systemverilog
// If req is asserted, ack must be asserted within 1 to 3 clock cycles.
property req_ack_prop;
  @(posedge clk) req |-> ##[1:3] ack;
endproperty

assert property(req_ack_prop);
```

### Transaction Diagram: Request-Acknowledge

```mermaid
sequenceDiagram
    participant Design
    Note over Design: Clock Edge 1
    Design->>Design: `req` goes HIGH
    Note over Design: Clock Edge 2 (##1)
    Note over Design: Clock Edge 3 (##2)
    Design->>Design: `ack` goes HIGH (Assertion Passes)
    Note over Design: Clock Edge 4 (##3)
```

### Key Operators in SVA
- `|->` (Overlapping Implication): If LHS is true, check RHS on the *same* clock cycle.
- `|=>` (Non-Overlapping Implication): If LHS is true, check RHS on the *next* clock cycle.
- `##N` (Clock Delay): Wait `N` clock cycles.

## Functional Coverage

While code coverage tells you what lines of code executed, **Functional Coverage** tells you if the *features* you intended to test were actually tested (e.g., "Did we test all burst lengths in AXI?").

### Covergroups and Coverpoints

A `covergroup` encapsulates coverage definitions. A `coverpoint` defines a specific variable or expression to sample.

```systemverilog
class Transaction;
  rand bit [1:0] mode;
  rand bit [3:0] length;

  covergroup cg;
    cp_mode: coverpoint mode {
      bins mode_read = {0};
      bins mode_write = {1};
      bins mode_idle = {2, 3};
    }
    cp_length: coverpoint length; // Auto-generates bins for 0-15

    // Cross coverage: did we see all lengths for both read and write?
    cross cp_mode, cp_length;
  endgroup

  function new();
    cg = new(); // Must instantiate the covergroup
  endfunction
endclass
```

Coverage is collected by calling `cg.sample()`, often in a UVM Monitor when a new transaction is observed.

## Notes Section:
### Ah-ha moments:
- Assertions fail if something bad happens. Coverage fails (doesn't reach 100%) if something good *didn't* happen. They are complementary!
