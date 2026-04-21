# Concept 00a: SystemVerilog OOP Basics

## Object-Oriented Programming (OOP) in SystemVerilog

OOP allows us to structure verification environments by thinking of data and the operations on that data as a single entity known as an "object."

### Key Concepts

1.  **Class:** A blueprint or template. It defines properties (variables) and methods (tasks/functions).
2.  **Object:** An instance of a class occupying memory.
3.  **Handle:** A pointer to an object. In SystemVerilog, handles are safe (no pointer arithmetic).

### Visualization: Class vs. Object vs. Handle

```mermaid
graph TD
    subgraph "Class Definition (Blueprint)"
        C[Class: Transaction]
        P[Properties: addr, data]
        M[Methods: print, randomize]
        C --- P
        C --- M
    end

    subgraph "Simulation Memory"
        H1[Handle: tr1] --> O1((Object 1\\naddr=0x10\\ndata=0xFF))
        H2[Handle: tr2] --> O2((Object 2\\naddr=0x20\\ndata=0xAA))
        H3[Handle: tr3] -.->|null| Null[null]
    end
```

### Inheritance and Polymorphism

*   **Inheritance:** Creating a new class (derived class) from an existing class (base class). The derived class inherits properties and methods.
*   **Polymorphism:** The ability of different objects to respond to the same function call in their own way. Achieved using `virtual` methods. When a base handle points to an extended object, calling a virtual method executes the extended object's version.

### Visualization: Polymorphism

```mermaid
classDiagram
    class Transaction {
        +int id
        +int data
        +print() void (virtual)
    }

    class ExtendedTransaction {
        +int address
        +print() void (overrides)
    }

    Transaction <|-- ExtendedTransaction : Extends
```
