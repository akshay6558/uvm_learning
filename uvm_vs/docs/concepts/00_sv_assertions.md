# Concept 0: SystemVerilog Assertions (SVA)

Assertions are used to verify design intent and check temporal conditions over time. They are categorized into Immediate and Concurrent assertions.

## 1. Immediate Assertions

Evaluated immediately when the code executes, just like an `if` statement. Usually placed in procedural blocks (like functions or tasks).

```systemverilog
always_comb begin
  assert (a != b) else $error("a and b cannot be equal!");
end
```

## 2. Concurrent Assertions (SVA)

Evaluated continuously over time, synchronized to a clock. They are used to verify complex sequences of events (protocols).

### SVA Building Blocks

1.  **Boolean Expressions**: Basic conditions (e.g., `req == 1`).
2.  **Sequences**: A sequence of boolean expressions over time.
    *   `##n` : Delay operator (wait `n` clock cycles).
    *   `##[m:n]` : Variable delay (wait between `m` and `n` cycles).
3.  **Properties**: Combines sequences and defines implication.
4.  **Assert/Cover/Assume**: Actions taken based on the property.

### Implication Operators

Implication checks if an antecedent (cause) leads to a consequent (effect). If the antecedent is false, the assertion is ignored (vacuously true), rather than failing.

*   **Overlapping (`|->`)**: The consequent starts on the *same* clock cycle the antecedent finishes.
*   **Non-overlapping (`|=>`)**: The consequent starts on the *next* clock cycle. (`|=>` is identical to `|-> ##1`)

### Example: AXI Handshake

```systemverilog
// If valid is asserted, it must remain high until ready is asserted.
property p_axi_handshake;
  @(posedge clk) (valid && !ready) |=> valid;
endproperty

assert property (p_axi_handshake) else $error("AXI Protocol Violation!");
```