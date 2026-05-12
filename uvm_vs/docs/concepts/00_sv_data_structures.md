# Concept 0: SystemVerilog Data Structures

SystemVerilog provides advanced data structures that are incredibly useful in testbenches for storing transactions, keeping track of expected data, and modeling memories.

## Dynamic Arrays
- Arrays whose size can be set or changed at runtime.
- Use `new[size]` to allocate memory.
- Useful when you don't know the exact size needed at compile time (e.g., a burst payload in AXI).

```systemverilog
int my_dyn_array[];
my_dyn_array = new[5]; // Allocate 5 integers
```

## Queues
- Variable-size, ordered collections.
- Provide methods like `push_back`, `push_front`, `pop_back`, `pop_front`.
- Ideal for FIFOs and storing transactions to be checked by a scoreboard.

```systemverilog
int my_queue[$];
my_queue.push_back(10);
int val = my_queue.pop_front();
```

## Associative Arrays
- Like dictionaries or hash maps in Python/C++.
- Elements are accessed via an index of a specific type (e.g., `string`, `int`, `bit [31:0]`).
- Do not allocate contiguous memory. Instead, memory is allocated only when an entry is written.
- **Crucial for memory modeling**: A 32-bit address space (4GB) is too large for a static array, but an associative array easily handles sparse memory accesses.

```systemverilog
bit [7:0] mem[bit [31:0]]; // 8-bit data, 32-bit address
mem[32'hDEADBEEF] = 8'hAA; // Only consumes memory for this one entry
```
