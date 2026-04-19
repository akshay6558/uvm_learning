# Concept 3: SystemVerilog Data Structures

## Why specialized Data Structures?
Hardware verification requires tracking transactions, memory models, and dynamic lists. Standard Verilog arrays aren't enough. SystemVerilog introduces dynamic arrays, queues, and associative arrays.

## Data Structure Types

### 1. Dynamic Arrays
Arrays whose size can be set or changed at runtime using `new[]`. Best for contiguous data where the size is known at runtime but not compile time.

```systemverilog
int d_array[]; // Declaration
d_array = new[5]; // Allocation
```

### 2. Queues
Similar to a dynamic array, but optimized for adding/removing elements at both ends (like FIFOs or LIFOs). Extremely common in UVM scoreboards and monitors.
- Uses `[$]` syntax.
- Methods: `push_back()`, `push_front()`, `pop_back()`, `pop_front()`.

```mermaid
graph LR
    A(Data In) -->|push_back| B[[Queue: idx 0, 1, 2, ... N]]
    B -->|pop_front| C(Data Out)
```

### 3. Associative Arrays
Key-Value pairs, like Python dictionaries or C++ maps. Ideal for modeling sparse memory (e.g., a 4GB memory where you only write to 10 addresses).

```systemverilog
int memory[int]; // Key is int, Value is int
memory[32'hFFFF_0000] = 42;
```

```mermaid
pie title Associative Array Memory Map (Sparse)
    "Used Address 0x0000" : 1
    "Unused Space" : 98
    "Used Address 0xFFFF" : 1
```

### 4. Structs
Used to group related variables together. Can be packed (contiguous bits, like a vector) or unpacked (like a C struct).

```systemverilog
typedef struct packed {
  bit [3:0] id;
  bit [31:0] addr;
} axi_header_s;
```

## Comparison Guide

| Feature | Dynamic Array | Queue | Associative Array |
| :--- | :--- | :--- | :--- |
| **Size** | Set at runtime | Automatically scales | Automatically scales |
| **Index Type** | Integer (0 to N) | Integer (0 to N) | Any type (int, string, class) |
| **Best For** | Variable size payloads | FIFOs, Lists of transactions | Sparse Memory, Lookup tables |

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1. Queues are the bread-and-butter of SV testbenches. Master `push_back()` and `pop_front()`.
