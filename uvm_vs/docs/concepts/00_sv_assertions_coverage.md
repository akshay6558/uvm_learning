# Concept: Assertions and Coverage

## Assertions

SystemVerilog Assertions (SVA) are used to check temporal behaviors and timing relationships in the design.

### Concurrent vs Immediate Assertions

- **Immediate Assertions**: Evaluated like a standard procedural statement (`if` statement).
  `assert (a == b) else $error("Mismatch");`
- **Concurrent Assertions**: Evaluated continuously over time, synchronized to a clock.

### Timing Visualization (Properties)

```mermaid
sequenceDiagram
    participant CLK as Clock
    participant REQ as Request
    participant ACK as Acknowledge

    Note over CLK, ACK: property: @(posedge clk) REQ |=> ACK

    CLK->>REQ: Cycle 1
    REQ->>ACK: Asserted!
    CLK->>ACK: Cycle 2 (Check ACK here)
```

### Key Operators
- `|->` (Overlapping Implication): The consequent starts in the same clock cycle as the antecedent match.
- `|=>` (Non-Overlapping Implication): The consequent starts in the next clock cycle.
- `##N` (Delay): Wait N clock cycles.

## Functional Coverage

Coverage measures how much of the design intent has been exercised by the stimulus. It tells you "Are we done testing?"

### Coverage Components

1. **Covergroup**: Container for coverage definitions.
2. **Coverpoint**: A specific variable or expression to sample.
3. **Bins**: Categories of values for a coverpoint.

```systemverilog
covergroup cg_axi_addr @(posedge clk);
  cp_addr: coverpoint addr {
    bins low_range  = {[0:100]};
    bins mid_range  = {[101:200]};
    bins high_range = {[201:255]};
  }
endgroup
```
