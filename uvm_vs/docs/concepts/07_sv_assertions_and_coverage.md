# Assertions and Coverage in SystemVerilog

Verification isn't just about driving stimulus; it's about checking behavior and measuring completeness.

## 1. SystemVerilog Assertions (SVA)

Assertions are used to verify design properties (rules). If a rule is violated, the assertion fails and reports an error. SVA is highly favored because it is concise and simulation engines optimize SVA execution.

### Immediate Assertions
- Checked instantaneously, like an `if` statement.
- Used in procedural blocks (`always`, `initial`, `functions`, `tasks`).

```systemverilog
always_comb begin
    if (valid)
        assert (data != 0) else $error("Data cannot be zero when valid is high");
end
```

### Concurrent Assertions
- Evaluated over multiple clock cycles.
- Define a `property` that describes sequential behavior using SVA sequences and operators.
- Triggered on a clock edge.

**Key Operators:**
- `|->` (Overlapping Implication): If the antecedent is true, check the consequent on the *same* clock cycle.
- `|=>` (Non-overlapping Implication): If the antecedent is true, check the consequent on the *next* clock cycle.
- `##N` (Delay): Wait N clock cycles.
- `[*N:M]` (Consecutive Repetition): Signal remains true for N to M cycles.

```mermaid
sequenceDiagram
    participant Clock
    participant REQ
    participant ACK
    Note over Clock,ACK: Property: req |-> ##[1:3] ack
    Clock->>REQ: Cycle 1: High (Antecedent met)
    Note over ACK: Checking consequent over next 3 cycles
    Clock->>ACK: Cycle 2: Low
    Clock->>ACK: Cycle 3: High (Consequent met, Assertion PASS)
```

---

## 2. Functional Coverage

While Code Coverage (Line, Toggle, Branch) is automatically extracted by the simulator, **Functional Coverage** is user-defined. It answers the question: *"Did my testbench generate all the interesting scenarios I care about?"*

### Covergroups, Coverpoints, and Bins

- **Covergroup:** A container for coverage definitions. It must be instantiated and sampled (either explicitly with `.sample()` or triggered by an event like a clock edge).
- **Coverpoint:** Specifies a specific variable or expression to track.
- **Bins:** The specific values or ranges we want to see for a coverpoint. By default, SV creates auto-bins, but explicitly defining bins is best practice.
- **Cross Coverage:** Tracks the combination of two or more coverpoints occurring simultaneously.

```mermaid
mindmap
  root((Functional Coverage))
    Covergroup (cg_fsm)
      Coverpoint (State)
        Bin s0
        Bin s1
        Bin s2
        Illegal Bin s3
      Coverpoint (Req)
        Bin req_0
        Bin req_1
      Cross (State x Req)
        Combination s0_req1
        Combination s1_req0
        etc...
```

### Coverage Driven Verification (CDV)
UVM heavily relies on CDV. You define your coverage goals first. You write constrained random tests. You run simulations with different seeds until coverage reaches 100%. If coverage is stuck, you write targeted directed tests or adjust constraints for the remaining holes.
