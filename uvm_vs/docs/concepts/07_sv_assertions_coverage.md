# Concept 07: SystemVerilog Assertions & Coverage

## SystemVerilog Assertions (SVA)
Assertions are used to verify design intent and flag errors when timing rules or logical conditions are violated.

*   **Immediate Assertions:** Executed sequentially like regular code. `assert(a == b);`
*   **Concurrent Assertions:** Evaluated over time, synchronized to a clock.

### SVA Sequences and Properties
*   **Sequence:** A pattern of signals over time.
*   **Property:** Contains sequences and implies conditions.
*   **Implication Operators:**
    *   `|->` (Overlapping): Consequent starts on the *same* clock tick.
    *   `|=>` (Non-overlapping): Consequent starts on the *next* clock tick.

```systemverilog
property p_req_ack;
  @(posedge clk) req |-> ##[1:3] ack;
endproperty
assert property (p_req_ack);
```

```mermaid
sequenceDiagram
    participant clk
    participant req
    participant ack
    Note over clk, ack: req |-> ##[1:3] ack
    clk->>req: Cycle 1: req=1
    clk->>ack: Cycle 2 (Valid)
    clk->>ack: Cycle 3 (Valid)
    clk->>ack: Cycle 4 (Valid)
    Note over clk, ack: If ack=1 in cycle 2, 3, or 4, assertion PASSES
```

## Functional Coverage
While code coverage measures what lines of code were executed, *functional coverage* measures whether specific features of the test plan were exercised.

*   **Covergroup:** Encapsulates the coverage model and specifies a sampling event (like a clock edge).
*   **Coverpoint:** Defines a specific variable or expression to monitor.
*   **Bins:** Categorizes the values of a coverpoint into ranges or specific hits.

```systemverilog
covergroup cg_axi @(posedge clk);
  cp_burst: coverpoint burst_type {
    bins fixed = {2'b00};
    bins incr  = {2'b01};
    bins wrap  = {2'b10};
  }
endgroup
```
