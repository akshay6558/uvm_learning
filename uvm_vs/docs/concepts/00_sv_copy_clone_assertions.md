# SystemVerilog Copy, Clone, Assertions & Coverage

## 1. Copy and Clone Mechanisms

In verification (especially UVM), you frequently need to duplicate transaction objects. Understanding the difference between handle assignment, shallow copy, and deep copy is critical.

### Assignment vs. Shallow Copy vs. Deep Copy

1.  **Handle Assignment (`p2 = p1`):**
    *   Does *not* create a new object.
    *   Both handles point to the exact same object in memory. Modifying `p2` modifies `p1`.

2.  **Shallow Copy (`p2 = new p1`):**
    *   Creates a *new* object.
    *   Copies all scalar properties (ints, bits).
    *   **The Catch:** If `p1` contains handles to other objects, the shallow copy only copies the *handles*, not the underlying objects. Both `p1` and `p2` will share those internal objects.

3.  **Deep Copy (Custom `copy()` / `clone()`):**
    *   Creates a *new* object.
    *   Copies scalar properties.
    *   Recursively creates new copies of any internal objects.
    *   *Requires custom implementation by the user.*

### Visualizing Copy Types

```mermaid
graph LR
    subgraph Original
        H1[Handle p1] --> O1[Object A]
        O1 -->|Internal Handle| IO1[Internal Obj B]
    end

    subgraph Assignment p2=p1
        H2[Handle p2] --> O1
    end

    subgraph Shallow Copy p3=new_p1
        H3[Handle p3] --> O2[New Object A']
        O2 -->|Shares Handle| IO1
    end

    subgraph Deep Copy p4=p1.clone
        H4[Handle p4] --> O3[New Object A'']
        O3 -->|New Instance| IO2[New Internal Obj B']
    end
```

### Implementing `copy()` and `clone()`

In UVM, you typically implement a `do_copy()` function. In pure SV, a common pattern is:

1.  `copy(target)`: Copies data from `this` object to the `target` object.
2.  `clone()`: Creates a new handle, calls `copy()` to fill it, and returns it.

---

## 2. Assertions

Assertions are statements about the expected behavior of a design. If an assertion evaluates to false, it generates an error.

1.  **Immediate Assertions:**
    *   Evaluated immediately when the code execution reaches them.
    *   Placed in procedural blocks (`always`, `initial`, `tasks`).
    *   *Example:* `assert (a == b) else $error("Mismatch!");`

2.  **Concurrent Assertions:**
    *   Evaluate continuously across clock cycles.
    *   Look for sequences of events over time.
    *   *Keywords:* `property`, `sequence`, `assert property`.
    *   *Example:* `assert property (@(posedge clk) req |=> ack);` (If `req` is high, `ack` must be high on the *next* clock edge).

### Assertion Timing Operators

*   `|->` (Overlapping Implication): If the antecedent is true, check the consequent on the *same* clock cycle.
*   `|=>` (Non-overlapping Implication): If the antecedent is true, check the consequent on the *next* clock cycle.
*   `##N` (Delay): Wait for N clock cycles. `##[1:3]` means wait between 1 and 3 cycles.

---

## 3. Functional Coverage

Coverage measures *what* you have tested. Functional coverage measures if specific design features, scenarios, or corner cases have been exercised by the testbench.

*   **Covergroup:** A block that encapsulates the coverage model. Usually sampled on a clock edge.
*   **Coverpoint:** Specifies a specific variable to monitor (e.g., state, address).
*   **Bins:** Categorizes the values a coverpoint can take. You define bins for the specific values or ranges you care about testing.

### Coverage Flow

```mermaid
graph TD
    A[Testbench Generates Stimulus] --> B[DUT Processes Data]
    B --> C[Monitor Observes Signals]
    C --> D[Covergroup Samples Data]
    D --> E{Did value fall into a Bin?}
    E -- Yes --> F[Increment Bin Hit Count]
    E -- No --> G[Ignore or Default Bin]
    F --> H[Calculate Total Coverage %]
```
