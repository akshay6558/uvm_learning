# SystemVerilog Data Structures

SystemVerilog provides several flexible data structures essential for verification, specifically for managing sequences, tracking expected data (scoreboarding), and modeling memories.

## 1. Queues

Queues are dynamic arrays that allow elements to be added and removed from both ends efficiently. They are similar to FIFOs or LIFO stacks.

- **Declaration:** `data_type queue_name[$];`
- **Use Case:** Scoreboards (storing expected transactions), driver pipelines, sequencers.

### Key Methods

- `push_back(item)` / `push_front(item)`: Add an item.
- `pop_back()` / `pop_front()`: Remove and return an item.
- `size()`: Returns the number of elements.
- `delete()`: Clears the queue.

```systemverilog
int my_queue[$];
int val;

my_queue.push_back(10); // Queue: [10]
my_queue.push_back(20); // Queue: [10, 20]
my_queue.push_front(5); // Queue: [5, 10, 20]

val = my_queue.pop_front(); // val = 5, Queue: [10, 20]
```

## 2. Dynamic Arrays

Dynamic arrays are arrays whose size can be set and changed during runtime. Unlike static arrays, their memory is allocated dynamically.

- **Declaration:** `data_type array_name[];`
- **Use Case:** Payloads of variable length (e.g., ethernet packets, AXI burst data).

### Key Methods

- `new[size]`: Allocates memory for the array.
- `size()`: Returns the size of the array.
- `delete()`: Deallocates memory.

```systemverilog
bit [7:0] payload[]; // Declaration

payload = new[4]; // Allocate 4 bytes
payload[0] = 8'hAA;
payload[1] = 8'hBB;

// Resize while keeping old data
payload = new[8](payload);
```

## 3. Associative Arrays

Associative arrays are like dictionaries or hash maps in other languages. They map a key to a value. The key can be of almost any data type (e.g., int, string, class handle). Memory is allocated only when an element is added.

- **Declaration:** `value_type array_name[key_type];`
- **Use Case:** Modeling sparse memories, lookup tables, tracking transactions by ID.

### Key Methods

- `exists(key)`: Checks if an entry for the key exists (returns 1 or 0).
- `first(key)` / `next(key)`: Used for iterating through the array.
- `delete(key)`: Removes a specific entry, or `delete()` to clear all.
- `num()`: Returns the number of elements.

```systemverilog
// Mapping a 32-bit address to an 8-bit data value
bit [7:0] mem[bit [31:0]];

mem[32'h0000_1000] = 8'hFF;
mem[32'hFFFF_E000] = 8'h42;

if (mem.exists(32'h0000_1000)) begin
  $display("Data at 1000 is %0h", mem[32'h0000_1000]);
end
```

## Visualization: Data Structure Comparison

```mermaid
graph TD
    A[Data Structures] --> B(Queues: [$])
    A --> C(Dynamic Arrays: [])
    A --> D(Associative Arrays: [key_type])

    B -.-> B1[FIFO/LIFO behavior]
    B -.-> B2[Fast push/pop ends]

    C -.-> C1[Contiguous memory]
    C -.-> C2[Variable length payloads]

    D -.-> D1[Sparse memory modeling]
    D -.-> D2[Key-Value pairs]
```
