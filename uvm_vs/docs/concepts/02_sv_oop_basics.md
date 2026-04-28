# SystemVerilog OOP Basics

## 🧠 Core Concepts

SystemVerilog object-oriented programming (OOP) brings software engineering concepts to hardware verification. The main pillars are:

1. **Encapsulation:** Hiding internal state and requiring all interaction to be performed through an object's methods.
2. **Inheritance:** Creating new classes based on existing ones to promote code reuse.
3. **Polymorphism:** The ability of different object types to respond to the same method call in a way that is specific to their type.

## 🏗️ Class Architecture

```mermaid
classDiagram
    class BaseTransaction {
        +int address
        +int data
        +print() void
    }
    class ReadTransaction {
        +int read_delay
        +print() void
    }
    class WriteTransaction {
        +int write_strobe
        +print() void
    }
    BaseTransaction <|-- ReadTransaction
    BaseTransaction <|-- WriteTransaction
```

## 🗺️ Memory Map Visualization

When objects are created, handles (pointers) point to memory locations:

```mermaid
graph LR
    H1[Handle: BaseTransaction tr] -.-> O1((Null))

    H2[Handle: WriteTransaction wr] --> O2{{Object: WriteTransaction Memory}}
    O2 --> F1[address]
    O2 --> F2[data]
    O2 --> F3[write_strobe]

    style O1 fill:#f9f,stroke:#333,stroke-width:2px
    style O2 fill:#bbf,stroke:#333,stroke-width:2px
```

## 🔑 Key Terms

- **Class:** A blueprint (like `struct` but with methods).
- **Object:** An instance of a class occupying physical memory.
- **Handle:** A reference/pointer to an object.
- **virtual method:** Enables polymorphism. When a virtual method is called via a base class handle pointing to a derived class object, the derived class's method executes.
