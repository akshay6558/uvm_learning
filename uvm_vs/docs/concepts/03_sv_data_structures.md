# Concept 3: SystemVerilog Data Structures

SystemVerilog provides several advanced data structures that are heavily used in verification environments, specifically arrays, queues, and associative arrays.

## 1. Arrays

### Fixed-Size (Packed and Unpacked)

*   **Packed Arrays:** Stored as a contiguous block of bits. Used for hardware modeling (e.g., vectors, memory).
*   **Unpacked Arrays:** Stored as independent elements in memory. Used for software/testbench modeling.

```systemverilog
// Packed: 8 bits wide (contiguous block)
bit [7:0] my_byte;

// Unpacked: Array of 8 bits (stored separately)
bit my_array [7:0];

// Mixed: Array of 4 elements, each 8 bits wide
bit [7:0] memory [0:3];
```

### Dynamic Arrays

Dynamic arrays are unpacked arrays whose size is determined at runtime. They are ideal when the size of data is unknown during compile time.

```systemverilog
int dyn_arr[];           // Declaration (size is 0)

initial begin
  dyn_arr = new[5];      // Allocate 5 elements
  dyn_arr[0] = 10;
  dyn_arr = new[10](dyn_arr); // Resize to 10, keeping old data
  $display("Size: %0d", dyn_arr.size()); // Returns 10
end
```

## 2. Queues

Queues are dynamic data structures that allow elements to be added or removed from either end quickly. They are excellent for modeling FIFOs and transaction lists in UVM sequences.

```mermaid
graph LR
    A[Push Front] --> B[(Queue)]
    B --> C[Pop Back]
    D[Push Back] --> B
    B --> E[Pop Front]
```

```systemverilog
int my_queue[$];         // Declaration
int val;

initial begin
  my_queue.push_back(10);  // Queue: {10}
  my_queue.push_back(20);  // Queue: {10, 20}
  my_queue.push_front(5);  // Queue: {5, 10, 20}

  val = my_queue.pop_front(); // val=5, Queue: {10, 20}

  // Can be accessed like an array
  $display("Element at index 1: %0d", my_queue[1]); // Prints 20
end
```

## 3. Associative Arrays

Associative arrays are similar to hash maps or dictionaries in other languages. They map an index of any data type (the "key") to a value. They are crucial for modeling sparse memory and scoreboards.

```mermaid
graph LR
    Key1["Key: 32'h0000_1000"] --> Val1["Value: 8'hAA"]
    Key2["Key: 32'hFFFF_0000"] --> Val2["Value: 8'h55"]
    Key3["Key: (string) 'status'"] --> Val3["Value: 1"]
```

```systemverilog
// Associative array mapping 32-bit int index to 8-bit int value
int mem [int];

// Associative array mapping string index to int value
int scoreboard [string];

initial begin
  mem[32'h0000_1000] = 8'hAA;
  mem[32'hFFFF_0000] = 8'h55;

  if (mem.exists(32'h0000_1000)) begin
    $display("Memory exists at address.");
  end

  scoreboard["tx_count"] = 15;
  scoreboard["rx_count"] = 10;
end
```

### Summary Comparison

| Feature | Fixed Array | Dynamic Array | Queue | Associative Array |
| :--- | :--- | :--- | :--- | :--- |
| **Size** | Fixed at compile time | Set/changed at runtime | Dynamic (grows/shrinks) | Dynamic (sparse) |
| **Index Type** | Integer | Integer | Integer | Any data type (int, string, class) |
| **Memory Allocation**| Contiguous (packed) | Contiguous | Non-contiguous | Non-contiguous (nodes) |
| **Best Use Case** | Hardware representation | Buffers of unknown size | FIFOs, transaction lists | Sparse memory, scoreboards, maps |

## Array Methods

SystemVerilog provides powerful built-in methods for data structures (especially queues and dynamic arrays):
*   `find()`: Returns elements matching a condition.
*   `find_index()`: Returns indices of matching elements.
*   `sum()`: Sums the elements.
*   `sort()`/`rsort()`: Sorts elements ascending/descending.
*   `unique()`: Returns unique elements.

```systemverilog
int q[$] = {1, 2, 2, 4, 5};
int res[$];

initial begin
  res = q.find(x) with (x > 2); // res = {4, 5}
  res = q.unique();             // res = {1, 2, 4, 5}
  $display("Sum: %0d", q.sum()); // Prints 14
end
```
