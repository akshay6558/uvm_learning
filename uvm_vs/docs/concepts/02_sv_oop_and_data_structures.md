# SystemVerilog OOP & Data Structures

Understanding OOP concepts and data structures is foundational to learning UVM. The UVM framework heavily relies on classes and dynamic memory allocation.

## Object-Oriented Programming (OOP)

In SystemVerilog, a `class` is an object-oriented construct consisting of data (properties) and tasks/functions (methods).

### Inheritance and Polymorphism

Inheritance allows a new class (derived class) to inherit properties and methods from an existing class (base class). Polymorphism allows treating a derived class object as a base class object and calling overridden virtual methods.

```mermaid
classDiagram
    class transaction {
        +bit [31:0] addr
        +bit [31:0] data
        +new()
        +display() void
    }
    class read_transaction {
        +bit read_enable
        +display() void
    }
    class write_transaction {
        +bit [3:0] wstrb
        +display() void
    }

    transaction <|-- read_transaction
    transaction <|-- write_transaction
```

### Deep vs. Shallow Copy

- **Shallow Copy (`new` or assignment):** Copies the top-level properties of the object. If the object contains handles to other objects, only the handles are copied, not the objects themselves. Both original and copy point to the same nested objects.
- **Deep Copy (custom `copy()` method):** Copies the object and all objects it references. Completely independent copies.

```mermaid
graph TD
    subgraph Shallow Copy
    A1[Packet 1] -->|handle| T1[Transaction Object A]
    A2[Packet 2] -->|handle| T1
    end

    subgraph Deep Copy
    B1[Packet 1] -->|handle| T2[Transaction Object B]
    B2[Packet 2] -->|handle| T3[Transaction Object C]
    end
```

## Data Structures

SystemVerilog provides several array types. Choosing the right one is crucial for performance and capability.

### 1. Dynamic Arrays
Arrays whose size can be determined and changed at runtime using the `new[]` constructor. Useful when the size is unknown at compile time but contiguous memory is needed.

### 2. Queues
Variable-size, ordered collections of homogeneous elements. Queues support fast insertion and deletion anywhere (using `push_back`, `push_front`, `insert`, `pop_back`, etc.).

### 3. Associative Arrays
Arrays that allocate storage for elements only when they are written. Highly sparse arrays accessed by a key (e.g., an address or a string). Essential for modeling memory.

```mermaid
block-beta
  columns 4
  Title["Memory Map (Associative Array)"]
  space:3

  Key1["Key: 0x00"] Value1["Value: 'Config'"] space:2
  Key2["Key: 0x10"] Value2["Value: 'Status'"] space:2
  Key3["Key: 0x40"] Value3["Value: 'DataIn'"] space:2
```
