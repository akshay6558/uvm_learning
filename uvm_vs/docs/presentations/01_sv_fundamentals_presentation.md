---
marp: true
theme: default
paginate: true
header: 'Phase 3: SystemVerilog Fundamentals'
footer: 'UVM Learning Journey'
---

# SystemVerilog Fundamentals
## Essential Building Blocks for Verification

---

## 1. Object-Oriented Programming (OOP) in SV

SystemVerilog uses classes to represent data and behavior.

```mermaid
classDiagram
    class BaseTransaction {
        +int addr
        +int data
        +print()
    }
    class ReadTransaction {
        +int rresp
        +print()
    }
    class WriteTransaction {
        +int wstrb
        +print()
    }
    BaseTransaction <|-- ReadTransaction
    BaseTransaction <|-- WriteTransaction
```

- **Inheritance**: `ReadTransaction extends BaseTransaction`
- **Polymorphism**: Base class handles holding child class objects. Calling `virtual void print()` executes the child's version.

---

## 2. SystemVerilog Data Structures

Choosing the right collection:

```mermaid
graph TD
    A[Data Collections] --> B(Arrays)
    A --> C(Queues)
    B --> D[Fixed/Packed]
    B --> E[Dynamic `[]`]
    B --> F[Associative `[type]`]
```

- **Dynamic Array**: Size set at runtime (`new[size]`). Good for variable-length payloads.
- **Queue**: Like a dynamic array but easily resizable at ends (`push_back`, `pop_front`). Excellent for scoreboards/FIFOs.
- **Associative Array**: Key-value pairs (like Hash/Dict). Good for sparse memory modeling.

---

## 3. Object Copying: Shallow vs Deep vs Clone

How objects are duplicated in memory.

```mermaid
flowchart LR
    subgraph Shallow Copy
        Obj1[Obj1: a=1, b_ptr] --> |shares| Inner(InnerObj)
        Obj2[Obj2: a=1, b_ptr] --> |shares| Inner
    end
```

- **Shallow Copy**: `obj2 = new obj1`. Copies primitives, but pointers (handles) to internal objects are shared!
- **Deep Copy**: Custom `copy()` method. Creates new instances of internal objects too.
- **Clone**: Custom method returning a deep-copied handle of the base type (common in UVM).

---

## 4. Assertions (SVA)

Automated checks to ensure design intent.

- **Immediate Assertions**: Like an `if` statement. Executes immediately.
  `assert(x == y) else $error("Mismatch!");`

- **Concurrent Assertions**: Evaluated over time (clock cycles).
  `assert property (@(posedge clk) req |=> ack);`

```mermaid
sequenceDiagram
    participant clk
    participant req
    participant ack
    Note over clk,ack: req |=> ack (Next cycle)
    clk->>req: 1
    clk->>ack: 0 (Cycle N)
    clk->>req: 0
    clk->>ack: 1 (Cycle N+1 - PASS!)
```

---

## 5. Functional Coverage

Measuring *what* has been tested.

- **Covergroup**: Container for coverage definitions.
- **Coverpoint**: A specific variable to track.
- **Bins**: Ranges or specific values for the coverpoint.
- **Cross Coverage**: Combinations of multiple coverpoints.

*Goal: Ensure your random stimulus hit all the interesting corner cases defined in the verification plan.*
