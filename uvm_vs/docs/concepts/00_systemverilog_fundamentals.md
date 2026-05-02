# Concept: SystemVerilog Fundamentals

SystemVerilog provides the object-oriented backbone needed for constructing advanced testbenches like those in UVM. This document visually outlines core concepts.

## Object-Oriented Flowchart
Understanding class instantiation and extension is critical.

```mermaid
graph TD
    A[Class Definition] --> B[Handle Declaration]
    B --> C[Object Allocation via 'new()']
    C --> D{Is handle base or extended?}
    D -->|Extended| E[Access to all inherited + new properties]
    D -->|Base| F[Access only to base properties]
    F -.->|Polymorphism| G[Virtual method calls execute extended logic]
```

## Shallow Copy vs Deep Copy

```mermaid
graph LR
    subgraph Original
        O1[Transaction Object] --> |Payload Handle| P1[Payload Object]
    end

    subgraph Shallow Copy
        S1[Copied Transaction] --> |Payload Handle| P1
    end

    subgraph Deep Copy
        D1[Copied Transaction] --> |Payload Handle| P2[New Payload Object]
    end
```
* **Shallow Copy** copies properties but objects referenced by handles are shared.
* **Deep Copy** creates an entirely independent duplicate, including nested objects. The `clone()` pattern relies on this.
