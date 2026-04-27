# Concept 06: SystemVerilog Data Structures

## Overview
Testbenches require flexible ways to store, retrieve, and manipulate data. SystemVerilog provides several advanced data structures beyond simple static arrays.

## 1. Dynamic Arrays
Dynamic arrays are sized at runtime using the `new[]` operator. They are useful when the number of elements is not known at compile time but remains relatively stable once allocated.

```systemverilog
int dyn_arr[];
initial begin
  dyn_arr = new[5]; // Allocate 5 elements
  dyn_arr = new[10](dyn_arr); // Resize to 10, keeping original 5
end
```

## 2. Queues
Queues are variable-size arrays that can grow and shrink dynamically. They are extremely common in testbenches for modeling FIFOs, transaction scoreboards, and buffers.

*   `push_back()`, `push_front()`
*   `pop_back()`, `pop_front()`
*   `insert()`, `delete()`

```systemverilog
int q[$];
q.push_back(10);
int val = q.pop_front();
```

## 3. Associative Arrays
Associative arrays are used for sparse memory modeling or when the index is not a contiguous integer (e.g., using a `string` or a large memory `address` as the index). They do not allocate memory for empty elements.

```mermaid
block-beta
  columns 2
  block:header1
    "Index / Key"
  end
  block:header2
    "Value"
  end
  block:row1_1
    "32'h0000_1000"
  end
  block:row1_2
    "8'hFF"
  end
  block:row2_1
    "32'hFFFF_0000"
  end
  block:row2_2
    "8'hAA"
  end
```

```systemverilog
byte mem[int];
mem[32'h1000] = 8'hFF;
if (mem.exists(32'h1000)) $display("Memory access hit!");
```
