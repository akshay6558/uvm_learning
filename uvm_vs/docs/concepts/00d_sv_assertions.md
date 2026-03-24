# SystemVerilog Assertions (SVA)

SystemVerilog Assertions (SVA) are used to formally specify the expected behavior of a design. They verify that specific conditions hold true over time. SVA statements can be simulated to check functionality or used with formal verification tools to mathematically prove properties.

## 1. Immediate Assertions

Immediate assertions check a condition at the exact moment they are executed. They do not depend on a clock edge and evaluate like a standard `if` statement.

- **Use Case:** Checking static properties, like bounds checks or invalid parameter values within a function or procedural block.
- **Syntax:** `assert (expression) [pass_statement] else [fail_statement];`

```systemverilog
always_comb begin
  // Check that the address is never all ones
  addr_check: assert (address != 32'hFFFF_FFFF) else
    $error("Address is uninitialized (all 1s)");
end
```

## 2. Concurrent Assertions

Concurrent assertions describe behavior that spans across multiple clock cycles. They continuously monitor a property at specific sampling events (usually clock edges).

- **Use Case:** Checking sequential protocols (like AXI handshakes), state transitions, and complex timing relationships.
- **Syntax:** `assert property (property_name);`

### Components of a Concurrent Assertion

1. **Boolean Expression:** Basic conditions (`req == 1`).
2. **Sequence:** A series of Boolean expressions over time. Built using the implication operator `|->` or delays `##N`.
3. **Property:** Binds sequences with sampling events (clocks) and conditions (disable iff).

```systemverilog
property req_ack_prop;
  // At the positive edge of clk, if reset is low
  @(posedge clk) disable iff (!rst_n)

  // If `req` is high...
  req |->
  // ...then `ack` must be high exactly 1 clock cycle later
  ##1 ack;
endproperty

// Assert the property
assert_req_ack: assert property (req_ack_prop) else
  $error("Request was not acknowledged after 1 cycle!");
```

## 3. Implication Operators

Implication operators are fundamental to concurrent assertions. They dictate *when* a sequence should be checked.

- **Overlapping Implication (`|->`):** The consequence is checked in the *same* clock cycle that the antecedent completes.
  - `A |-> B` means: "If A is true now, check that B is true *now*."
- **Non-Overlapping Implication (`|=>`):** The consequence is checked in the *next* clock cycle after the antecedent completes. (Equivalent to `|-> ##1`).
  - `A |=> B` means: "If A is true now, check that B is true *next cycle*."

```systemverilog
// Example: Valid must remain high until Ready is asserted (AXI handshake)
property valid_until_ready;
  @(posedge clk) disable iff (!rst_n)
  (valid && !ready) |=> valid;
endproperty
```

## Visualization: Transaction Flow

```mermaid
sequenceDiagram
    participant Requester
    participant Responder

    Note over Requester, Responder: Concurrent Assertion:<br/>req |=> ack

    Requester->>Responder: req (Clock 1)

    Note right of Responder: wait ##1 cycle

    Responder-->>Requester: ack (Clock 2)

    Note right of Requester: Assertion PASS
```
