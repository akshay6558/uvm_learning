# SystemVerilog OOP & Data Structures

## Object-Oriented Programming (OOP) in SV

SystemVerilog introduced OOP to hardware verification, allowing us to create dynamic, reusable, and modular testbenches (like UVM).

### 1. Classes and Objects
- **Class:** A blueprint containing properties (variables) and methods (functions/tasks).
- **Object:** An instance of a class, created using the `new()` constructor.
- **Handle:** A pointer to an object. In SV, you don't directly manipulate objects; you manipulate handles.

```mermaid
classDiagram
    class Transaction {
        +bit[31:0] addr
        +bit[31:0] data
        +new()
        +display()
    }
    class AXI_Transaction {
        +bit[3:0] burst_len
        +new()
        +display()
    }
    Transaction <|-- AXI_Transaction : Inheritance
```

### 2. Inheritance and Polymorphism
- **Inheritance (`extends`):** A child class inherits properties and methods from a parent class.
- **`super` keyword:** Used in a child class to call methods from the parent class (e.g., `super.new()`).
- **Polymorphism:** A parent handle can point to a child object. If a method is declared as `virtual` in the parent, calling it via the parent handle will execute the *child's* overridden version.

---

## Data Structures

SystemVerilog provides advanced data structures ideal for verification.

### 1. Dynamic Arrays
- Size is not fixed at compile time.
- Allocated at runtime using `new[size]`.
- Good for storing payloads of unknown size.

```mermaid
block-beta
  columns 5
  space:2 title["Dynamic Array dyn_arr[]"] space:2
  block:e0
    v0["dyn_arr[0]"]
  end
  block:e1
    v1["dyn_arr[1]"]
  end
  block:e2
    v2["..."]
  end
  block:e3
    v3["dyn_arr[N-1]"]
  end
  space
```

### 2. Queues
- Variable-size, ordered collections.
- Can insert/remove elements anywhere, but optimized for push/pop at the front and back.
- Perfect for modeling FIFOs or scoreboards.
- Declared with `[$]`. Methods: `push_back()`, `push_front()`, `pop_back()`, `pop_front()`.

```mermaid
flowchart LR
    In[Push Back] --> Q1[Item 3] --> Q2[Item 2] --> Q3[Item 1] --> Out[Pop Front]
    style Q1 fill:#f9f,stroke:#333,stroke-width:2px
    style Q2 fill:#f9f,stroke:#333,stroke-width:2px
    style Q3 fill:#f9f,stroke:#333,stroke-width:2px
```

### 3. Associative Arrays
- Key-Value pairs (Hash Maps/Dictionaries).
- Size is dynamic, memory is allocated only when an entry is written.
- Keys can be strings, integers, classes, etc.
- Perfect for sparse memory modeling (Memory Maps).

```mermaid
block-beta
  columns 3
  space title["Associative Array (Memory Map)"] space
  k1["Key: 32'h0000"] arrow1["-->"] v1["Val: 8'hFF"]
  k2["Key: 32'h1000"] arrow2["-->"] v2["Val: 8'hAA"]
  k3["Key: 32'hF000"] arrow3["-->"] v3["Val: 8'h55"]
```
