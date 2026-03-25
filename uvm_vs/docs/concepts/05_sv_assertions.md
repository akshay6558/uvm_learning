# SystemVerilog Assertions (SVA)

Assertions act like watchdogs in your design. They continuously monitor signals and alert you if the design violates specified rules or protocols. They are heavily used in creating robust monitors in UVM.

## 1. Immediate vs Concurrent Assertions

There are two main types of assertions in SystemVerilog:

*   **Immediate Assertions:** Executed like procedural statements (e.g., inside an `always` block). They evaluate a condition at that exact moment in simulation time.
*   **Concurrent Assertions:** Evaluated continuously over time, based on a clock. They are used to check *temporal* behavior (e.g., "if signal A happens, signal B must happen 2 clocks later").

### Immediate Assertion Example

```systemverilog
always_comb begin
  // Check if read and write are mutually exclusive
  assert (!(read_enable && write_enable)) else
    $error("Read and Write enables cannot be active at the same time!");
end
```

### Concurrent Assertion Example

Concurrent assertions typically use properties. The `assert property` statement is evaluated at every clock tick.

```systemverilog
// Check that if request (req) is high, acknowledge (ack) goes high 1 to 3 clocks later
property p_req_ack;
  @(posedge clk) req |-> ##[1:3] ack;
endproperty

a_req_ack: assert property(p_req_ack) else
  $error("Acknowledge did not follow request within 1-3 clock cycles!");
```

## 2. Sequences and Properties

To write complex temporal checks, we build assertions using a hierarchy:

1.  **Boolean expressions:** The basic building blocks (e.g., `req == 1`).
2.  **Sequences:** Describe a sequence of events over time.
3.  **Properties:** Add implication logic (if-then) and pass/fail conditions to sequences.

```mermaid
sequenceDiagram
    participant Clock
    participant Req
    participant Ack

    Note over Clock,Req: Implication (|->)
    Clock->>Req: Tick 1: Req=1 (Trigger)
    Req->>Ack: Wait 2 Ticks (##2)
    Clock->>Ack: Tick 3: Ack=1 (Check Pass)
```

### Key Operators

*   `##n`: Delay by `n` clock cycles.
*   `|->`: Overlapped Implication. If the left side (antecedent) is true, check the right side (consequent) on the *same* clock cycle.
*   `|=>`: Non-overlapped Implication. If the left side is true, start checking the right side on the *next* clock cycle (equivalent to `|-> ##1`).
*   `$rose(sig)`: True if the signal transitioned from 0 to 1 on this clock.
*   `$fell(sig)`: True if the signal transitioned from 1 to 0 on this clock.
*   `$stable(sig)`: True if the signal did not change value.

### Example: AXI Handshake Assertion

In the AXI protocol, once `VALID` is asserted, it must remain stable until `READY` is asserted.

```systemverilog
property p_axi_valid_stable;
  @(posedge clk)
    // If VALID rose and READY is low...
    ($rose(valid) && !ready)
    |=>
    // ...then on the next clock, VALID must be stable
    // (We only check this until READY is high, which breaks the check)
    $stable(valid) until ready;
endproperty

a_axi_handshake: assert property(p_axi_valid_stable)
  else $error("VALID signal changed before READY was asserted!");
```
