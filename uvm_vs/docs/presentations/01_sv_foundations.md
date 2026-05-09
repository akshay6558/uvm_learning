---
marp: true
theme: default
paginate: true
---

# SystemVerilog Foundations for UVM
### Phase 0: Essential Building Blocks

---

## Object-Oriented Programming

- **Class vs Object:** A class is a blueprint; an object is an instance in memory.
- **Handles:** Pointers to objects.
- **Inheritance:** `extends` allows reusing and augmenting base class behavior.

---

## Polymorphism in Action

```mermaid
classDiagram
    class Packet {
      +int addr
      +int data
      +print() virtual
    }
    class WritePacket {
      +bit write_enable
      +print()
    }
    Packet <|-- WritePacket
```

*Assigning a `WritePacket` handle to a `Packet` base type still executes the overridden `print()` method.*

---

## Data Structures

- **Dynamic Arrays:** Sized at runtime (`new[size]`).
- **Queues:** Ordered, variable-size collections (`q[$]`). Heavy usage in UVM!
- **Associative Arrays:** Key-value pairs for sparse memory modeling (`array[key_type]`).

---

## Deep vs Shallow Copy

```mermaid
flowchart LR
    subgraph Shallow Copy
      A[p1 handle] --> O1(Packet Object)
      O1 --> N(Nested Object)
      B[p2 handle] --> O2(New Packet Object)
      O2 --> N
    end
```

*In a shallow copy, both parent objects point to the **same** nested object.*
*UVM's `clone()` method facilitates **deep copies** where nested objects are also duplicated.*

---

## Assertions & Coverage

- **Assertions:** Check for functional correctness.
  - *Immediate:* Procedural execution.
  - *Concurrent:* Evaluated over time/clocks.

- **Coverage:** Measures what has been tested.
  - *Covergroups/Coverpoints:* Define variables to sample.
  - *Cross:* Analyze combinations of variables.
