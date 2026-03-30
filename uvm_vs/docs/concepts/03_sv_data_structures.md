# Concept 3: SystemVerilog Data Structures

## What are Data Structures in SystemVerilog?

SystemVerilog provides specialized data structures for handling dynamic, variable-length, or sparse data. These are crucial for building flexible and robust testbenches, managing queues of transactions, caching results, or storing randomly sized payloads.

### 1. Queues

Queues are dynamic, ordered collections that can grow or shrink during runtime. They are ideal for implementing FIFOs, transaction buffering, or managing lists of items. They support efficient insertion and deletion at both ends.

**Syntax**: `data_type queue_name[$];`

```systemverilog
// Declaration
int my_queue[$];

// Initialization
my_queue = '{1, 2, 3};

// Common Methods
my_queue.push_back(4); // Add 4 to the end
int val = my_queue.pop_front(); // Remove and return the first element (1)
my_queue.insert(1, 5); // Insert 5 at index 1

// Visualization
$display("Queue size: %0d", my_queue.size());
```

### 2. Dynamic Arrays

Dynamic arrays are one-dimensional arrays whose size can be set or changed during runtime. They are useful when the number of elements is unknown at compile time but remains relatively stable after initialization (unlike queues, which are designed for frequent resizing).

**Syntax**: `data_type array_name[];`

```systemverilog
// Declaration
byte my_dyn_array[];

// Allocation (must be sized before use)
my_dyn_array = new[5]; // Allocate 5 bytes

// Initialization
my_dyn_array = '{8'hAA, 8'hBB, 8'hCC, 8'hDD, 8'hEE};

// Resizing while preserving existing contents
my_dyn_array = new[10](my_dyn_array);

// Visualization
$display("Dynamic Array size: %0d", my_dyn_array.size());
```

### 3. Associative Arrays

Associative arrays are used when the index space is very large or sparse (e.g., memory modeling, address maps). They store elements using key-value pairs, where the key can be of any data type (often an integer or string). Memory is allocated only when an element is assigned, saving space for sparse datasets.

**Syntax**: `data_type array_name[index_type];`

```systemverilog
// Declaration (index is an int, value is a byte)
byte mem[int];

// Declaration (index is a string, value is an int)
int string_map[string];

// Initialization
mem[32'h1000] = 8'hFF;
string_map["key1"] = 42;

// Common Methods
if (mem.exists(32'h1000))
  $display("Value at 0x1000: %h", mem[32'h1000]);

mem.delete(32'h1000); // Remove the entry

// Iteration
int idx;
if (mem.first(idx)) begin
  do
    $display("mem[%h] = %h", idx, mem[idx]);
  while (mem.next(idx));
end
```

## Check Your Understanding

- When would you choose a Queue over a Dynamic Array?
- Why are Associative Arrays preferred for modeling large address spaces (like a 4GB memory map)?
- What does the `size()` method return for each of these three structures?
