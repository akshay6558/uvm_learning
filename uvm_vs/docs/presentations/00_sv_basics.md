---
marp: true
theme: default
paginate: true
header: 'SystemVerilog Foundation (Phase 0)'
footer: 'UVM Verification Journey'
---

# Phase 0: SystemVerilog Foundation
## Building Blocks for UVM

---

# Why SystemVerilog OOP?

Hardware description uses modules (static). Verification requires dynamic environments.

*   **Modules:** Exist physically in silicon. Persist forever.
*   **Classes:** Exist dynamically in memory. Created and destroyed as needed (e.g., packets flowing through a network).
*   **UVM is 100% Class-Based:** To understand UVM, you must master classes.

---

# OOP Flow

```mermaid
graph LR
    A[Class<br>(Blueprint)] -->|new| B(Object<br>in Memory)
    C[Handle<br>ptr] -->|assign| B
```

*   **Handle != Object**: Declaring `packet p;` creates a handle, not an object. It is `null`.
*   You must call `p = new();` to create the object.

---

# Data Structures in SV

SV adds powerful software-like data structures:

*   **Dynamic Arrays `[]`**: Size determined at runtime. Good for payloads.
*   **Queues `[$]`**: Variable size, optimized for pushing/popping. Essential for Scoreboards and FIFOs.
*   **Associative Arrays `[type]`**: Hash maps. Excellent for sparse memory models where indices are not sequential.

---

# The Copy/Clone Dilemma

How do you duplicate a transaction?

1.  **Assignment (`p2 = p1`)**: NO. Both point to the same object.
2.  **Shallow Copy (`p2 = new p1`)**: MAYBE. Copies base types, but *shares* internal objects. Dangerous in UVM!
3.  **Deep Copy (`clone()`)**: YES. Creates a completely distinct duplicate, including all internal objects. Required for UVM transactions.

---

# Assertions & Coverage

How do we know we are done?

*   **Assertions (The "Checker")**: Does the design violate rules?
    *   *Concurrent:* `@(posedge clk) req |=> ack;`
*   **Coverage (The "Measure")**: Did we test everything?
    *   *Covergroups & Bins:* Track which states, values, or transitions occurred during simulation.
