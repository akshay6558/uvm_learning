---
marp: true
theme: default
paginate: true
header: 'Phase 0: SystemVerilog Foundation'
footer: 'UVM AXI Learning Series'
---

# SystemVerilog Foundation
Mastering OOP and Data Structures for UVM

---

# Why SystemVerilog OOP?

- **Modularity:** Encapsulate logic (e.g., a Driver class handles only driving).
- **Reusability:** Inheritance allows extending basic features (e.g., AXI read transaction extending from a base AXI transaction).
- **Dynamic Allocation:** Create transactions on-the-fly, essential for randomized testing.

---

# Handles vs Objects

In SystemVerilog, `packet p1;` creates a **handle** (a pointer), NOT an object.
You must call `p1 = new();` to allocate memory for the object.

```mermaid
graph LR
    H[Handle 'p1'] -.->|Before new| Null[null]
    H -->|After new| O[Object in Memory]
```

---

# The Copying Problem

When capturing transactions in a Monitor to send to a Scoreboard, you must use **Deep Copy**.

- **Shallow Copy (`new p1`)**: Copies the top-level class, but nested handles still point to the original sub-objects.
- **Deep Copy (`clone()`)**: Recursively copies all nested objects so the new object is completely independent.

---

# Data Structures Summary

| Structure | Use Case | Example |
|---|---|---|
| **Dynamic Array** | Unknown size at compile time | `int arr[]; arr = new[10];` |
| **Queue** | FIFO buffers (Scoreboards) | `int q[$]; q.push_back(5);` |
| **Associative Array** | Sparse Memory Modeling | `int mem[int]; mem[32'hFFFF] = 1;` |

---

# Functional Coverage

- **Covergroup**: Container for coverage metrics.
- **Coverpoint**: Specifies exactly what variable/signal we are tracking.
- **Bins**: The specific values we expect to see.

```systemverilog
coverpoint addr {
  bins low = {[0:100]};
  bins high = {[1000:2000]};
}
```

---

# Next Steps
1. Complete `sv_oop_practice.sv`
2. Answer Checkpoint 07
3. Proceed to UVM Phase 1!
