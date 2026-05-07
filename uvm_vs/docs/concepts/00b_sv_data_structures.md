# Concept 0b: SystemVerilog Data Structures

SystemVerilog provides advanced data structures essential for verification, particularly when dealing with unpredictable transaction counts and sparse memory models.

### 1. Queues
Variable-size, ordered collections. Ideal for FIFOs, scoreboards, and storing transactions.
- Fast access to the front and back.
- Indicated by `[$]`.

**Methods:**
- `push_back(val)`, `push_front(val)`
- `pop_back()`, `pop_front()`
- `insert(index, val)`, `delete(index)`
- `size()`

```systemverilog
int q[$];
q.push_back(10); // q = {10}
q.push_front(5); // q = {5, 10}
```

### 2. Dynamic Arrays
Arrays whose size can be set or changed at runtime. Useful when payload sizes vary per transaction.
- Indicated by `[]`.
- Allocated using the `new[]` operator.

**Methods:**
- `size()`, `delete()`

```systemverilog
byte payload[];
payload = new[100]; // Allocate 100 bytes
payload = new[200](payload); // Resize to 200, keeping old data
```

### 3. Associative Arrays
Hash tables. Used for sparse memory modeling where declaring a massive contiguous array is impractical.
- Indexed by any data type (e.g., `int`, `string`, `logic [31:0]`).
- Only allocates memory when an entry is written.

**Methods:**
- `exists(index)`, `first(index)`, `last(index)`, `next(index)`, `prev(index)`, `delete(index)`

```systemverilog
logic [31:0] sparse_mem[logic [63:0]]; // 64-bit address, 32-bit data
sparse_mem[64'hFFFF_0000] = 32'hDEADBEEF;
```
