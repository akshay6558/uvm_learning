# Slide Deck: SystemVerilog Foundation

---
## Slide 1: Welcome to SystemVerilog OOP
- **Class:** The blueprint.
- **Object:** The instance in memory.
- **Why OOP?** Reusability, Modularity, Abstraction.
- *In UVM, Tests, Envs, Agents, and Transactions are all Classes!*

---
## Slide 2: Polymorphism (The Power of `virtual`)

```mermaid
classDiagram
    class Base {
        +virtual display()
    }
    class ChildA {
        +display()
    }
    class ChildB {
        +display()
    }
    Base <|-- ChildA
    Base <|-- ChildB
```
- A Base handle can point to ChildA or ChildB.
- Calling `display()` executes the *Child's* specific implementation.

---
## Slide 3: Deep vs Shallow Copy

```mermaid
flowchart LR
    subgraph Shallow
        A1[Handle A] --> Mem1(Object Memory)
        B1[Handle B] --> Mem1
    end

    subgraph Deep
        A2[Handle A] --> Mem2(Object Memory)
        B2[Handle B] --> Mem3(New Copied Memory)
    end
```
- **Shallow:** Copies top-level, shares nested objects.
- **Deep:** Fully independent duplicate. **Crucial for Scoreboards!**

---
## Slide 4: Data Structures
- **Queues (`[$]`):** Dynamic, fast front/back access. Great for FIFOs and transaction lists.
- **Dynamic Arrays (`[]`):** Sized at runtime. Great for payload data.
- **Associative Arrays (`[type]`):** Key-value pairs. Great for sparse memory or transaction IDs.

---
## Slide 5: Assertions & Coverage
- **Assertions:** "Is the protocol behaving correctly?" (Correctness).
- **Coverage:** "Have we tested all possible scenarios?" (Completeness).
- *Both are required for sign-off!*
