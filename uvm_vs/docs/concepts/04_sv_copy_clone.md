# Shallow vs Deep Copy in SystemVerilog

## 🧠 Core Concepts

When copying objects, understanding *what* is actually being copied is crucial to avoid unintended side-effects.

### 1. Handle Assignment
Simply assigning one handle to another does **not** copy the object. Both handles point to the exact same memory location.

```systemverilog
Packet p1 = new();
Packet p2 = p1; // p2 points to the SAME object as p1
```

### 2. Shallow Copy
Using the `new` operator with an existing object performs a shallow copy. It creates a new object and copies all properties. However, if a property is a handle to *another* object, only the handle is copied, not the nested object.

```mermaid
graph TD
    subgraph Shallow Copy
        direction LR
        P1[p1] --> O1{{Packet Object 1}}
        O1 --> Addr1[addr: 10]
        O1 --> H1[config_handle]

        P2[p2] --> O2{{Packet Object 2}}
        O2 --> Addr2[addr: 10]
        O2 --> H2[config_handle]

        H1 --> Shared{{Config Object Memory}}
        H2 --> Shared
    end
```

### 3. Deep Copy
A deep copy creates a new object AND creates new copies of all nested objects. SystemVerilog doesn't have a built-in deep copy; you must implement a custom `copy()` method (which is standard practice in UVM via `do_copy`).

```mermaid
graph TD
    subgraph Deep Copy
        direction LR
        P1[p1] --> O1{{Packet Object 1}}
        O1 --> Addr1[addr: 10]
        O1 --> H1[config_handle]
        H1 --> C1{{Config Object 1}}

        P2[p2] --> O2{{Packet Object 2}}
        O2 --> Addr2[addr: 10]
        O2 --> H2[config_handle]
        H2 --> C2{{Config Object 2}}
    end
```

## ⚠️ The Danger of Shallow Copies
If you modify a nested object through a shallow copy, you are modifying it for the original object too! Always use custom deep `copy()` methods for complex objects like transactions and sequences.
