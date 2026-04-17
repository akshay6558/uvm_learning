# 02. SystemVerilog OOP & Data Structures

## 🏗️ Object-Oriented Programming (OOP) in SystemVerilog

SystemVerilog introduced OOP concepts to hardware verification, allowing for scalable, reusable, and structured testbenches.

### Key Concepts:
- **Classes:** Blueprints for objects. Contain properties (variables) and methods (functions/tasks).
- **Objects:** Instances of a class created using the `new()` constructor.
- **Inheritance:** Creating new classes based on existing ones using `extends`.
- **Polymorphism:** The ability to treat derived class objects as base class objects, usually involving `virtual` methods.
- **Encapsulation:** Hiding internal state using `local` or `protected` keywords.

## 📦 Data Structures

SystemVerilog provides advanced data structures specifically designed for verification tasks like stimulus generation and checking.

### 1. Queues
Queues are dynamic, continuous collections of elements. They are excellent for FIFOs and storing transactions.
- Syntax: `int my_queue[$];`
- Key Methods: `push_front()`, `push_back()`, `pop_front()`, `pop_back()`, `insert()`, `delete()`, `size()`.

### 2. Associative Arrays
Associative arrays are used when the index space is sparse or non-contiguous. Ideal for memory modeling or scoreboards.
- Syntax: `int my_assoc_array[int];` or `string name_map[string];`
- Key Methods: `exists()`, `first()`, `last()`, `next()`, `prev()`, `delete()`.

### 3. Dynamic Arrays
Arrays whose size is determined at runtime. Good for variable-length payloads.
- Syntax: `logic [7:0] payload[];`
- Key Methods: `new[]`, `size()`, `delete()`.

## 🗺️ Visualizing Memory & Data Structures

```mermaid
graph TD
    subgraph Data Structures
        Q[Queue: Index 0, 1, ..., N-1]
        AA[Associative Array: Sparse Keys]
        DA[Dynamic Array: Sized at Runtime]
    end

    subgraph Memory Modeling Example
        AA --> |Key: Address| Addr0(0x0000: Data A)
        AA --> |Key: Address| Addr1(0x1000: Data B)
        AA --> |Key: Address| Addr2(0xF000: Data C)
    end

    subgraph Queue Operations
        Head[Head] --> Q
        Q --> Tail[Tail]
        PushFront(push_front) --> Head
        PopFront(pop_front) --- Head
        PushBack(push_back) --> Tail
        PopBack(pop_back) --- Tail
    end
```
