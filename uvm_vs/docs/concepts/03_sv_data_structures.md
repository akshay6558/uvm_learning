# Concept 3: SystemVerilog Data Structures

## What are Data Structures in SystemVerilog?

SystemVerilog provides flexible and dynamic data structures designed for complex functional verification, moving beyond the fixed-size arrays found in basic Verilog.

## Key Concepts:

### 1. Queues
- Queues are dynamically sized 1-dimensional arrays.
- Perfect for FIFO/LIFO structures (like storing packets in a testbench monitor or driver).
- Can easily add/remove elements from both the front and back.
- Uses `$` syntax to denote a queue (`int my_queue[$];`).

#### Queue Methods
- `push_back(val)`: Adds an element to the end.
- `push_front(val)`: Adds an element to the beginning.
- `pop_back()`: Removes and returns the last element.
- `pop_front()`: Removes and returns the first element.
- `size()`: Returns the number of elements in the queue.

### 2. Dynamic Arrays
- Arrays whose size can be set and changed at runtime.
- Useful when the number of elements needed is not known at compile time (like packet payloads).
- Declared with empty brackets (`int my_dyn_array[];`).
- Must allocate memory using `new[size]` before use.
- Can be resized while retaining previous data using `new[new_size](old_array)`.

### 3. Associative Arrays
- "Sparse" arrays where elements are stored in a non-contiguous manner.
- Uses a data type (like integer, string, or logic) as an index (key).
- Perfect for modeling large memories (e.g., 32-bit address spaces) because memory is only allocated when a specific address is written to.
- Uses `[index_type]` syntax (`bit [31:0] mem[bit [31:0]];`).

#### Associative Array Methods
- `exists(key)`: Checks if an entry exists for the given key.
- `first(key)`: Gets the first key in the array.
- `next(key)`: Gets the next key after the given key.

## Data Structures at a Glance

| Structure | Syntax | Best Use Case | Dynamic Size | Memory Allocation |
| --------- | ------ | ------------- | ------------ | ----------------- |
| Fixed Array | `int arr[10];` | Known static size | No | Compile-time |
| Queue | `int q[$];` | FIFOs, buffers, tracking sequences | Yes | Automatic |
| Dynamic Array | `int d[];` | Payloads, runtime sized blocks | Yes | Manual (`new`) |
| Associative Array | `int a[int];` | Sparse memory models, lookup tables, string maps | Yes | Automatic per element |

## Summary
Choosing the right data structure (Queues for buffering, Dynamic Arrays for payloads, Associative Arrays for memory modeling) is critical for writing efficient and readable testbenches.
