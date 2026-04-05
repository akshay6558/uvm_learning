# SystemVerilog Data Structures

SystemVerilog provides advanced data structures that are incredibly useful in verification for tracking transactions, creating scoreboards, and managing dynamic data.

## 1. Dynamic Arrays

Arrays whose size can be set or changed at runtime. Useful when the amount of data is unknown at compile time but fixed during a specific operation (e.g., a burst payload).

*   **Declaration:** `int my_array[];`
*   **Allocation:** `my_array = new[10];` (creates 10 elements)
*   **Methods:** `.size()`, `.delete()`

```mermaid
block-beta
  columns 5
  space:2 title["Dynamic Array `my_array = new[5]`"] space:2
  block:e0:1
    e0_val["[0]"]
  end
  block:e1:1
    e1_val["[1]"]
  end
  block:e2:1
    e2_val["[2]"]
  end
  block:e3:1
    e3_val["[3]"]
  end
  block:e4:1
    e4_val["[4]"]
  end
```

## 2. Queues

Queues are like dynamic arrays but optimized for inserting and deleting elements at the front or back. They are heavily used in UVM for scoreboards and transaction FIFOs.

*   **Declaration:** `int my_queue[$];`
*   **Methods:**
    *   `.push_back(val)` / `.push_front(val)`
    *   `.pop_back()` / `.pop_front()`
    *   `.insert(index, val)` / `.delete(index)`

```mermaid
graph LR
    subgraph Queue `my_queue[$]`
    direction LR
    A[Front] --> B[val1] --> C[val2] --> D[val3] --> E[Back]
    end
    push_f[push_front] -.-> A
    pop_f[pop_front] -.-> A
    push_b[push_back] -.-> E
    pop_b[pop_back] -.-> E
```

## 3. Associative Arrays

Also known as dictionaries or hash maps. They use non-contiguous indices (like strings or specific integers) to store data. Perfect for modeling sparse memory spaces.

*   **Declaration:** `int memory[longint];` (Value is `int`, Key is `longint` address)
*   **Methods:** `.exists(key)`, `.first(key)`, `.next(key)`, `.delete(key)`

```mermaid
graph TD
    A[Associative Array `memory[int]`]
    A -->|Key: 0x1000| B(Value: 32'hDEADBEEF)
    A -->|Key: 0x8004| C(Value: 32'hCAFEBABE)
    A -->|Key: 0xFFFF| D(Value: 32'h00000000)
    style B fill:#f9f,stroke:#333,stroke-width:2px
    style C fill:#f9f,stroke:#333,stroke-width:2px
    style D fill:#f9f,stroke:#333,stroke-width:2px
```
