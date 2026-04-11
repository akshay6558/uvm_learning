# Concept 00: SystemVerilog Data Structures

SystemVerilog introduces several advanced data structures beyond simple static arrays, essential for handling dynamic verification data.

## 📏 Dynamic Arrays

Arrays whose size can be set or changed at runtime. Useful when the amount of data is not known at compile time.

```systemverilog
int dyn_arr[];           // Declaration
dyn_arr = new[5];        // Allocation
dyn_arr = new[10](dyn_arr); // Resize while keeping old elements
```

## 🚂 Queues

Queues are dynamic collections that can grow and shrink automatically. They are excellent for modeling FIFOs and keeping track of transactions.

### Key Methods:
- `push_back(val)` / `push_front(val)`
- `pop_back()` / `pop_front()`
- `insert(index, val)`
- `delete(index)`

```systemverilog
int q[$];
q.push_back(10);
q.push_back(20);
int val = q.pop_front(); // val is 10
```

### 🔄 Queue Flowchart

```mermaid
flowchart TD
    A[Start: Empty Queue q=$] --> B[q.push_back 10]
    B --> C{Queue: 10}
    C --> D[q.push_front 5]
    D --> E{Queue: 5, 10}
    E --> F[val = q.pop_back]
    F --> G{val = 10, Queue: 5}
```

## 📖 Associative Arrays

Associative arrays are like hash maps or dictionaries. They store data using a non-integer or sparse index. Useful for modeling huge memory spaces where only a few addresses are used.

```systemverilog
int mem[int]; // Index is int, value is int
mem[32'hFFFF_0000] = 55; // Sparse addressing!

string dict[string]; // Index is string
dict["apple"] = "red";
```

### 🗺️ Sparse Memory Visualization

```mermaid
graph TD
    subgraph Associative Array 'mem'
        A[Index: 32'h0000_1000] -->|Points to| B(Value: 8'hA1)
        C[Index: 32'hFFFF_E000] -->|Points to| D(Value: 8'hB2)
        E[Index: 32'h4000_0004] -->|Points to| F(Value: 8'hC3)
    end
    style A fill:#f9f
    style C fill:#f9f
    style E fill:#f9f
```
