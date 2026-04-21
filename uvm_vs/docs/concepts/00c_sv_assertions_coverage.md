# Concept 00c: Assertions and Coverage

## Assertions

Assertions are statements that must be true at a specific time. If false, an error is reported.

*   **Immediate Assertions:** Executed like a procedural statement. Checked at the moment they are encountered in simulation time (e.g., inside an `always_comb` block).
*   **Concurrent Assertions:** Evaluated over time, synchronized to a clock. Used for checking protocols and temporal relationships.

### Concurrent Assertion Flow

```mermaid
sequenceDiagram
    participant Clock
    participant Req
    participant Ack
    participant Assertion Engine

    Note over Assertion Engine: Property: @(posedge clk) Req |-> ##[1:3] Ack

    Clock->>Req: posedge clk (Req=1)
    Assertion Engine->>Assertion Engine: Start evaluating property

    Clock->>Ack: Cycle 1 (Ack=0)
    Clock->>Ack: Cycle 2 (Ack=1)
    Assertion Engine->>Assertion Engine: Match found! Assertion Pass.

    Clock->>Req: posedge clk (Req=1)
    Clock->>Ack: Cycle 1 (Ack=0)
    Clock->>Ack: Cycle 2 (Ack=0)
    Clock->>Ack: Cycle 3 (Ack=0)
    Assertion Engine->>Assertion Engine: Timeout. Assertion Fail!
```

## Functional Coverage

Functional coverage measures *what* features of the design have been stimulated, regardless of the code structure.

*   **Covergroup:** Encapsulates the specification of coverage. Tied to an event (like a clock edge).
*   **Coverpoint:** Specifies an integral expression to be covered (e.g., a specific variable).
*   **Cross:** Specifies the cross-product of two or more coverpoints. Useful for ensuring corner cases (e.g., specific state AND specific input) are hit.
