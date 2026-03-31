# Concept 04: SV Assertions and Coverage

## SystemVerilog Assertions (SVA)
Assertions are statements that explicitly define the expected behavior of a design. They continuously monitor signals during simulation and flag an error if the behavior is violated, effectively serving as "active checkers".

-   **Immediate Assertions:** Evaluated like an `if` statement when executed in procedural code.
-   **Concurrent Assertions:** Evaluated continuously, tied to a clock edge, and can span multiple clock cycles.

### Example Sequence
```mermaid
sequenceDiagram
    participant Clock
    participant Signal_A
    participant Signal_B
    participant Assertion_Monitor

    Clock->>Assertion_Monitor: Posedge Trigger
    Assertion_Monitor->>Signal_A: Check State
    Signal_A-->>Assertion_Monitor: High
    Assertion_Monitor->>Signal_B: Check Next Cycle
    Clock->>Assertion_Monitor: Next Posedge
    Signal_B-->>Assertion_Monitor: Low (Error!)
    Assertion_Monitor->>Assertion_Monitor: Report Failure
```

## Functional Coverage
Functional coverage measures how much of the design's *intended functionality* has been exercised by the testbench. It helps answer the question, "Are we done testing?"

-   **Covergroups:** Define the sets of signals to monitor.
-   **Coverpoints:** Specific conditions or values on those signals to track.
-   **Bins:** Categories within a coverpoint (e.g., specific values, ranges, or transitions).

### Coverage Flow
```mermaid
flowchart TD
    Stimulus[Generate Stimulus] --> DUT(Device Under Test)
    DUT --> Monitor[Monitor Signals]
    Monitor --> Covergroup[Sample Covergroup]
    Covergroup --> Analysis{Coverage Goal Reached?}
    Analysis -->|No| Stimulus
    Analysis -->|Yes| Done[Test Complete]
```