# SystemVerilog Assertions & Coverage

Assertions check that your design is behaving correctly, while coverage measures how much of the design/test space you have exercised.

## Assertions (SVA)

Assertions can be immediate or concurrent.

*   **Immediate Assertions:** Executed procedurally like an `if` statement. Best for zero-time checks inside procedural blocks (`always_comb`, `initial`).
*   **Concurrent Assertions:** Evaluated continuously over time, synchronized to a clock. Best for checking protocol rules over multiple cycles.

```mermaid
sequenceDiagram
    participant CLK as Clock
    participant REQ as Request
    participant GNT as Grant

    Note over REQ,GNT: Concurrent Property: req |-> ##[1:3] gnt
    CLK->>REQ: posedge
    REQ-->>GNT: Wait 1 to 3 cycles
    CLK->>GNT: posedge (Assertion PASS)
```

## Functional Coverage

Coverage is defined using covergroups, coverpoints, and bins.

*   **Covergroup:** The container for coverage models.
*   **Coverpoint:** A specific variable to track (e.g., `addr`, `state`).
*   **Bins:** The specific values or ranges you want to see hit (e.g., `bins low = {[0:7]};`).
*   **Cross Coverage:** Tracks the combinations of two or more coverpoints (e.g., specific `addr` with specific `wr_en`).

### Practice Files
*   `phase0_sv_foundation/sv_assertions.sv`
*   `phase0_sv_foundation/sv_coverage.sv`
