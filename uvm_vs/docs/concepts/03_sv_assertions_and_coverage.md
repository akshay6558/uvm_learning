# SystemVerilog Assertions and Coverage

## SystemVerilog Assertions (SVA)

Assertions are used to validate the behavior of a design. They verify that design intent matches execution. In verification, they are crucial for monitoring protocol compliance (like the AXI handshake).

### Immediate vs. Concurrent Assertions

1. **Immediate Assertions:** Executed like a procedural statement. They do not depend on clock cycles.
   - Usually placed in `initial` or `always_comb` blocks.
   - Ex: `assert(a == b) else $error("Mismatch");`

2. **Concurrent Assertions:** Evaluated continuously over time, based on a sampling clock.
   - Placed outside procedural blocks or inside `always_ff` / `always` blocks.
   - They look for sequences of events over multiple cycles.

### Concurrent Assertion Structure

```mermaid
graph TD
    A[Boolean Expression] --> B[Sequence]
    B --> C[Property]
    C --> D[Assertion Directive]

    subgraph Example
        E[req && !ack] --> F[req ##1 ack]
        F --> G[property p_handshake: @(posedge clk) req |=> ack]
        G --> H[assert property (p_handshake)]
    end
```

### Implication Operators
- `|->` (Overlapped): The consequent starts on the *same* clock cycle as the successful antecedent.
- `|=>` (Non-overlapped): The consequent starts on the *next* clock cycle.

---

## Functional Coverage

Coverage answers the question: "Are we done testing?" Functional coverage measures what features of the design have been exercised.

### Covergroups and Coverpoints

- **Covergroup:** A container for coverage models. Can be instantiated like a class.
- **Coverpoint:** Specifies a particular variable or expression to track.
- **Bins:** Categories within a coverpoint that count occurrences of specific values or transitions.

```mermaid
mindmap
  root((Coverage))
    Covergroup
      Instantiation
      Sampling trigger
    Coverpoint
      Variable tracking
      Condition (iff)
    Bins
      Explicit values
      Transitions
      Default/Ignore bins
    Cross Coverage
      Combinations of Coverpoints
```

### Example Concept: AXI Handshake Coverage

When verifying AXI, we might want to ensure we've hit various burst lengths and sizes.

```mermaid
graph LR
    subgraph Covergroup: cg_axi_transaction
        direction TB
        CP1[Coverpoint: Burst Length]
        CP2[Coverpoint: Burst Size]
        CR1[Cross: Length x Size]
    end

    CP1 --> CR1
    CP2 --> CR1
```
