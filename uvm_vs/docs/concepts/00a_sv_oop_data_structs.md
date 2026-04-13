# SystemVerilog Fundamentals: OOP & Data Structures

## Object-Oriented Programming (OOP)
SystemVerilog classes are the foundation of UVM. They encapsulate data (properties) and behavior (methods/functions).

### Inheritance and Polymorphism
Inheritance allows a new class (derived) to inherit the properties and methods of an existing class (base). Polymorphism lets a base class handle point to a derived class object, calling the derived class's overridden methods.

```mermaid
classDiagram
    class Transaction {
        +logic[31:0] addr
        +logic[31:0] data
        +void display()
    }
    class ExtendedTransaction {
        +logic[3:0] id
        +void display()
    }
    Transaction <|-- ExtendedTransaction
```

## Data Structures
SystemVerilog offers several advanced data structures:
- **Queues:** Dynamic arrays that can grow/shrink. Useful for storing items (FIFOs, scoreboards). `int_q[$]`
- **Associative Arrays:** Key-value pairs, great for modeling sparse memories. `logic [31:0] mem[int]`
- **Dynamic Arrays:** Sized at runtime. `byte payload[]`
