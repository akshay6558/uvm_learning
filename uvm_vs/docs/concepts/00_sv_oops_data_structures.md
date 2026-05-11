# SystemVerilog Object-Oriented Programming (OOP) & Data Structures

## 1. Object-Oriented Programming (OOP)

SystemVerilog extends basic Verilog by introducing classes and object-oriented capabilities, which are fundamental to UVM.

### Key Concepts

*   **Class:** A blueprint for an object. It defines the properties (variables) and methods (functions/tasks).
*   **Object:** An instance of a class, created in memory using the `new()` function.
*   **Handle:** A pointer to an object. When you declare a class variable (`transaction tr;`), you are declaring a handle. It is `null` until you point it to an object (`tr = new();`).
*   **Inheritance:** Creating a new class (derived/child class) based on an existing class (base/parent class) using the `extends` keyword.
*   **Polymorphism:** The ability of different objects to respond to the same method call in their own way. This is achieved using `virtual` methods.

### OOP Flowchart

```mermaid
graph TD
    A[Class Definition: Blueprint] --> B(Handle Declaration: Pointer)
    B --> C{new() called?}
    C -- No --> D[Handle is null]
    C -- Yes --> E[Object created in memory]
    E --> F[Handle points to Object]

    G[Base Class] -->|extends| H[Derived Class]
    H --> I[Inherits properties/methods]
    H --> J[Can override virtual methods]
```

### Encapsulation

SystemVerilog provides keywords to control access to class members:
*   `local`: Accessible only within the class where it is defined. Not accessible in derived classes.
*   `protected`: Accessible within the class and its derived classes.
*   `public` (default): Accessible from anywhere.

---

## 2. Data Structures

SystemVerilog provides advanced data structures beyond simple arrays, essential for verification tasks like holding generated transactions, modeling scoreboards, or tracking memory.

### Data Structure Selection Guide

```mermaid
graph TD
    A[Need to store data?] --> B{Fixed size?}
    B -- Yes --> C[Static Array]
    B -- No --> D{Need queue-like FIFO/LIFO behavior?}
    D -- Yes --> E[Queue '$']
    D -- No --> F{Are indices sequential integers?}
    F -- Yes --> G[Dynamic Array '[]']
    F -- No --> H[Associative Array 'typekey']
```

### Types of Arrays

1.  **Dynamic Arrays (`[]`):**
    *   Size can be set or changed at runtime using `new[]`.
    *   Good for variable-length payloads.
    *   *Syntax:* `int dyn_arr[]; dyn_arr = new[10];`

2.  **Queues (`[$]`):**
    *   Variable-size, contiguous collection.
    *   Optimized for pushing and popping elements from the front or back.
    *   Excellent for FIFOs, scoreboards, and transaction tracking.
    *   *Methods:* `push_back()`, `push_front()`, `pop_back()`, `pop_front()`, `insert()`, `delete()`.

3.  **Associative Arrays (`[key_type]`):**
    *   Elements are not stored sequentially.
    *   Used when the index space is sparse (e.g., modeling a large memory where only a few addresses are accessed) or non-integer (e.g., using strings as keys).
    *   *Syntax:* `int mem[longint]; mem[64'hFFFF_0000] = 5;`
    *   *Methods:* `exists()`, `first()`, `next()`, `delete()`.

### Memory Map Visualization (Associative Array Use Case)

```mermaid
block-beta
  columns 1
  Space["Sparse Memory (64-bit Address Space)"]
  block:MemSpace
    A["0x0000_0000"]
    B["... (Empty) ..."]
    C["0x1000_4000 : Data A"]
    D["... (Empty) ..."]
    E["0xFFFF_FFFF : Data B"]
  end
```
*An associative array only allocates memory for `0x1000_4000` and `0xFFFF_FFFF`, whereas a static or dynamic array would try to allocate the entire space, running out of memory.*
