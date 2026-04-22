# 00b. SystemVerilog Data Structures

SystemVerilog introduces dynamic data structures that are essential for verification.

## 1. Dynamic Arrays
Size is set at runtime. Useful when the number of elements is known before initialization but not at compile time.

```systemverilog
int d_array[]; // Declaration
d_array = new[5]; // Allocation
d_array = new[10](d_array); // Reallocation while keeping old data
```

## 2. Queues
Similar to linked lists. Elements can be added or removed from anywhere (usually front or back). Extremely common in UVM for scoreboards and sequences.

```mermaid
graph LR
    A[Push Front] --> B[Queue]
    B --> C[Pop Back]
    D[Push Back] --> B
    B --> E[Pop Front]
```

```systemverilog
int q[$]; // Declaration
q.push_back(10);
q.push_front(20);
int val = q.pop_back();
```

## 3. Associative Arrays
Key-value pairs (like a dictionary or hash map). Useful for sparse memory modeling where assigning a huge contiguous array would waste memory.

```mermaid
graph TD
    A[Associative Array Map]
    A -->|Key: 0x1000| B[Value: 8'hFF]
    A -->|Key: 0x2040| C[Value: 8'h00]
    A -->|Key: 0x8000| D[Value: 8'hAA]
```

```systemverilog
byte sparse_mem[int]; // Key is int, value is byte
sparse_mem[32'h1000] = 8'hFF;
if (sparse_mem.exists(32'h1000)) begin
  // ...
end
```
