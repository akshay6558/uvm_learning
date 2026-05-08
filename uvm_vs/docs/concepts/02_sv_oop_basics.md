# Concept: SystemVerilog OOP Basics

## What is OOP in SystemVerilog?

Object-Oriented Programming (OOP) allows us to create modular, reusable testbenches. Verification environments are built using **Classes**.

### Key Terminology
- **Class**: A blueprint (e.g., an AXI transaction structure).
- **Object**: An instance of a class occupying memory.
- **Handle**: A pointer to an object.

```mermaid
graph TD
    A[Class 'axi_item'] -->|new()| B[Object in Memory]
    C[Handle 'req'] -->|Points to| B
```

## Creating Objects and Handles

In SystemVerilog, declaring a variable of a class type creates a **handle**, not the object itself.

```systemverilog
class packet;
  int id;
endclass

packet p1;      // p1 is just a handle (null pointer)
p1 = new();     // Now p1 points to a newly allocated object
```

## Shallow Copy vs Deep Copy

When duplicating transactions in UVM (e.g., saving a packet in a scoreboard), copying correctly is critical.

### 1. Shallow Copy (using `new`)
Copies all variables of the class. However, if the class contains a handle to another object, only the **handle** is copied, not the underlying object. Both handles point to the same memory!

```systemverilog
packet p2;
p2 = new p1; // Shallow copy
```

```mermaid
graph LR
    subgraph Memory
        O1[Object 1]
        Sub[Sub-Object]
        O2[Object 2]
    end
    H1[p1] --> O1
    O1 --> Sub
    H2[p2] --> O2
    O2 --> Sub
    style Sub fill:#f96,stroke:#333,stroke-width:2px
```

### 2. Deep Copy (using `.copy()` or `.clone()`)
Creates a completely separate copy, including any nested objects. In UVM, we usually implement `do_copy()` and use `.clone()`.

```mermaid
graph LR
    subgraph Memory
        O1[Object 1]
        Sub1[Sub-Object A]
        O2[Object 2]
        Sub2[Sub-Object B]
    end
    H1[p1] --> O1
    O1 --> Sub1
    H2[p2] --> O2
    O2 --> Sub2
```

## Inheritance and Polymorphism
- **Inheritance (`extends`)**: Allows creating a derived class that inherits properties from a base class. (e.g., `class axi_error_item extends axi_item`)
- **Polymorphism**: Using a base class handle to point to a derived class object, calling virtual methods to execute the derived class's behavior.
