# SystemVerilog Data Structures

SystemVerilog provides advanced data structures that are heavily used in verification to model FIFOs, scoreboards, and memory.

## 1. Queues

A queue is a variable-size, ordered collection of homogeneous elements. It is similar to a dynamic array but provides built-in methods for easy insertion and deletion at both ends, making it ideal for modeling FIFOs.

*   **Declaration:** Uses the `$` symbol.
*   **Key Methods:** `push_back()`, `push_front()`, `pop_back()`, `pop_front()`, `insert()`, `delete()`, `size()`.

```systemverilog
int q[$]; // Declare queue of integers

initial begin
  q.push_back(10);  // q = {10}
  q.push_back(20);  // q = {10, 20}
  q.push_front(5);  // q = {5, 10, 20}

  $display("Popped: %0d", q.pop_back()); // Prints 20, q = {5, 10}
end
```

## 2. Associative Arrays

Associative arrays are used when the index is sparse or non-contiguous (e.g., modeling a large memory space like in an AXI slave). They use key-value pairs.

*   **Declaration:** `data_type array_name [index_type];`
*   **Key Methods:** `exists()`, `first()`, `last()`, `next()`, `prev()`, `delete()`.

```systemverilog
// Model a sparse memory (32-bit address, 32-bit data)
bit [31:0] sparse_mem [bit [31:0]];

initial begin
  sparse_mem[32'h1000] = 32'hDEADBEEF;
  sparse_mem[32'h2000] = 32'hCAFEBABE;

  if (sparse_mem.exists(32'h1000)) begin
    $display("Data at 0x1000: %h", sparse_mem[32'h1000]);
  end
end
```

## 3. Dynamic Arrays

Dynamic arrays are one-dimensional arrays whose size can be set or changed at runtime. They are useful when the required array size is not known at compile time but won't change frequently once set (unlike queues).

*   **Declaration:** `data_type array_name [];`
*   **Allocation:** `new[size]`

```systemverilog
int dyn_arr[];

initial begin
  dyn_arr = new[5]; // Allocate 5 elements
  foreach(dyn_arr[i]) dyn_arr[i] = i * 2;

  // Resize, keeping existing elements
  dyn_arr = new[10](dyn_arr);
end
```
