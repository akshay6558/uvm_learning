---
marp: true
theme: default
paginate: true
header: 'SystemVerilog Fundamentals Bootcamp'
footer: 'UVM Learning Journey - Phase 0'
---

# SystemVerilog Fundamentals
## Bootstrapping for UVM

---

# What is SystemVerilog OOP?

- **Classes:** Blueprints containing data (properties) and tasks/functions (methods).
- **Objects:** Instances of classes existing in memory.
- **Handles:** Pointers to those objects.

```systemverilog
class Packet;
  bit [31:0] addr;
endclass

Packet p;      // 'p' is a handle (null)
p = new();     // 'p' now points to a new object
```

---

# Inheritance & Polymorphism

- Build upon existing code without rewriting it.
- **Inheritance:** `class ErrorPacket extends Packet;`
- **Polymorphism:** A base class handle pointing to a derived object, executing the derived class's `virtual` methods. Essential for UVM factories and callbacks!

---

# Memory Management: Copy vs Clone

* **Assignment (`p2 = p1`):** Both handles point to the exact same object. Changing `p2.addr` changes `p1.addr`.
* **Shallow Copy (`p2 = new p1`):** Copies top-level properties. Shared nested objects!
* **Deep Copy (`p2.copy(p1)`):** Custom method recursively copying everything.
* **Clone:** Virtual method that creates a new object *and* performs a deep copy.

---

# Data Structures for Verification

*   **Dynamic Arrays (`[]`):** Sized at runtime (`new[10]`). Great for payloads.
*   **Queues (`[$]`):** Expand/shrink dynamically. Ideal for scoreboards and FIFOs (`push_back`, `pop_front`).
*   **Associative Arrays (`[key_type]`):** Key-value maps. Perfect for modeling sparse memory spaces.

```systemverilog
int memory[int]; // Associative Array
memory[32'hFF00] = 8'hAA;
```

---

# SystemVerilog Assertions (SVA)

- Describe design intent and check it during simulation.
- **Concurrent Assertions:** Tied to a clock.
- **Implication (`|=>`, `|->`):** If A happens, then B must happen.

```systemverilog
// Protocol Check: Valid must stay high until Ready
property valid_to_ready;
  @(posedge clk) (valid && !ready) |=> valid;
endproperty
```

---

# Functional Coverage

- "Did we test what we meant to test?"
- **Covergroups:** Containers for tracking variables.
- **Coverpoints:** Specific variables to track (e.g., `address`).
- **Bins:** Specific values or ranges we want to see (e.g., `bins high = {[100:255]};`).
