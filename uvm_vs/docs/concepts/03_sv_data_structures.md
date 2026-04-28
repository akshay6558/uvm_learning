# SystemVerilog Data Structures

## 🧠 Core Concepts

SystemVerilog introduces dynamic data structures essential for verification, where the exact amount of data isn't known at compile time.

### 1. Queues
Queues are flexible, dynamically sized arrays that allow fast insertion and deletion at both ends. Ideal for FIFOs and transaction lists.

```mermaid
graph LR
    subgraph Queue q [$]
        A[0: 10] --> B[1: 20] --> C[2: 30] --> D[3: 40]
    end
    push_front --> A
    push_back --> D
    pop_front -.-> A
    pop_back -.-> D
```

### 2. Dynamic Arrays
Arrays whose size can be set or changed at runtime using the `new[]` constructor. Useful when you know the size needed *during* simulation, but not before.

```systemverilog
int my_dyn_arr[]; // Declaration
my_dyn_arr = new[5]; // Allocation
my_dyn_arr = new[10](my_dyn_arr); // Resizing while keeping old values
```

### 3. Associative Arrays
Key-value stores (like HashMaps/Dictionaries in Python/Java). Useful for sparse memory modeling where indices are large (e.g., 32-bit addresses) and contiguous allocation would run out of memory.

```mermaid
graph TD
    subgraph Associative Array memory[int]
        K1[Key: 32'h0000_1000] --> V1[Value: 8'hFF]
        K2[Key: 32'hFFFF_E004] --> V2[Value: 8'hAA]
        K3[Key: 32'h0000_0008] --> V3[Value: 8'h00]
    end
```

## ⚖️ When to use what?

- **Queue:** Need FIFO/LIFO behavior, or frequent push/pop operations.
- **Dynamic Array:** Need a variable sized array that changes size infrequently.
- **Associative Array:** Modeling large, sparse memory spaces (e.g., a 4GB address space where only 100 bytes are used).
