---
marp: true
theme: default
paginate: true
header: 'Phase 0: SystemVerilog Fundamentals for UVM'
footer: 'UVM Learning Journey'
---

# SystemVerilog Fundamentals
## Building the foundation for UVM

---

# 1. OOP: Classes and Objects

- **Class:** A blueprint (properties + methods).
- **Object:** An instance in memory.
- **Handle:** A pointer.

```mermaid
classDiagram
    class Transaction {
        +bit [31:0] addr
        +bit [31:0] data
        +print()
    }
    class Handle {
        --> Points to Object in Memory
    }
```

---

# 2. Inheritance & Polymorphism

Base classes define standard behavior. Derived classes extend it.

```mermaid
classDiagram
    class Transaction {
        +virtual print()
    }
    class ReadTx {
        +bit read_enable
        +print()
    }
    class WriteTx {
        +bit write_enable
        +print()
    }
    Transaction <|-- ReadTx
    Transaction <|-- WriteTx
```

*Using `virtual` ensures the correct child method is called even when using a parent handle.*

---

# 3. Copy vs Clone in Memory

```mermaid
flowchart TD
    subgraph Shallow Copy
        H1[Handle A] -->|Points to| O1(Object 1 <br/> nested_obj)
        H2[Handle B] -->|Points to| O2(Object 2 <br/> nested_obj)
        O1 -.->|Shares| N1(Nested Object)
        O2 -.->|Shares| N1
    end
```

```mermaid
flowchart TD
    subgraph Deep Copy / Clone
        H3[Handle A] -->|Points to| O3(Object 1 <br/> nested_obj)
        H4[Handle B] -->|Points to| O4(Object 2 <br/> nested_obj)
        O3 -.->|Owns| N2(Nested Object 1)
        O4 -.->|Owns| N3(Nested Object 2)
    end
```

---

# 4. SystemVerilog Assertions (SVA)

Verifying timing relationships. Example: Request -> Acknowledge

```mermaid
sequenceDiagram
    participant REQ
    participant CLK
    participant ACK
    Note over REQ,ACK: Property: req |=> ack
    CLK->>REQ: Cycle 1: High
    CLK->>ACK: Cycle 2: Must be High!
    Note over ACK: Assertion Pass/Fail
```

---

# 5. Functional Coverage

Tracking what we've tested.

```mermaid
pie title Address Space Coverage Status
    "Low Range [0:255] (Hit)" : 30
    "Mid Range [256:1023] (Missed)" : 0
    "High Range [1024:$] (Hit)" : 70
```

Coverage drives our random constraint tuning!
