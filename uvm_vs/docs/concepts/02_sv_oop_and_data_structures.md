# SystemVerilog OOP and Data Structures

This document covers the core foundations of Object-Oriented Programming (OOP) and common data structures used in SystemVerilog, which are highly utilized in UVM.

## Object-Oriented Programming (OOP) Basics

In SystemVerilog, OOP allows verification engineers to create reusable, modular testbench components and transactions.

### Class and Object Relationship

```mermaid
graph TD
    A[Class 'axi_transaction'] -->|instantiate| B[Object Instance 'tx1']
    A -->|instantiate| C[Object Instance 'tx2']

    subgraph Class Definition
        D[Properties: addr, data, delay]
        E[Methods: randomize, print]
    end

    A -.-> D
    A -.-> E
```

### Handles and Memory Allocation

A handle is a pointer to an object. By default, a handle is `null`. You must explicitly construct an object using `new()`.

```mermaid
block-beta
  columns 3
  Handle["tx_handle"] space Object["Memory Allocated\naddr=0x0, data=0x0"]
  Handle -- "points to" --> Object
```

*When `new()` is called, memory is allocated, and the handle points to that specific memory block.*

### Inheritance and Polymorphism

Inheritance allows creating new classes (child/derived) based on existing classes (parent/base). Polymorphism means "many forms," allowing a base class handle to point to a derived class object, calling the appropriately overridden methods if they are declared `virtual`.

```mermaid
classDiagram
    class BaseTransaction {
        +bit [31:0] addr
        +virtual void display()
    }
    class ExtendedTransaction {
        +bit [31:0] data
        +void display()
    }
    BaseTransaction <|-- ExtendedTransaction : Inheritance
```

## Data Structures

SystemVerilog offers specialized data structures that are perfectly suited for queueing transactions, storing configurations, and modeling memories.

### 1. Queues
Queues are variable-size, ordered collections. They are incredibly useful for scoreboards or as FIFOs in drivers.

- `push_back()`, `push_front()`
- `pop_back()`, `pop_front()`
- `size()`, `delete()`

```mermaid
flowchart LR
    subgraph Queue Structure
    A[Element 0] --> B[Element 1] --> C[Element 2] --> D[...]
    end
    PushFront(push_front) --> A
    D --> PushBack(push_back)
```

### 2. Dynamic Arrays
Arrays whose size can be set or changed at runtime. Useful when the payload size of a transaction is determined randomly.

- Allocated using `new[size]`
- Can be resized while preserving data: `new[new_size](old_array)`

### 3. Associative Arrays
Arrays that do not have contiguous storage. They are allocated only when written to, making them ideal for modeling sparse memory (e.g., an entire address space where only a few addresses are accessed).

- Access via an index (often a `longint` address)
- Methods: `exists()`, `first()`, `next()`, `delete()`

```mermaid
graph LR
    subgraph Associative Array Concept
        K1[Key: 0x1000] --> V1[Value: 0xAA]
        K2[Key: 0x8000] --> V2[Value: 0xBB]
        K3[Key: 0xFFFF] --> V3[Value: 0xCC]
    end
```
