# SystemVerilog Advanced Data Structures

Verification requires flexible ways to store and manipulate data (e.g., packets, expected results). SystemVerilog provides several advanced data structures for this.

## 1. Dynamic Arrays
Unlike fixed-size arrays (`int my_array[10];`), dynamic arrays can be sized and resized at runtime.

*   **Syntax:** Empty square brackets `[]`
*   **Initialization:** Use `new[]`
*   **Use Case:** Storing a payload of variable length.

```systemverilog
int payload[];            // Declaration
payload = new[5];         // Allocate 5 elements
payload = '{1, 2, 3, 4, 5}; // Assign values
$display("Size: %0d", payload.size());
```

## 2. Queues
Queues are variable-size lists that can grow or shrink automatically. They are excellent for FIFO (First-In, First-Out) or LIFO buffers.

*   **Syntax:** Dollar sign brackets `[$]`
*   **Methods:** `push_back()`, `push_front()`, `pop_back()`, `pop_front()`, `insert()`, `delete()`
*   **Use Case:** Mailboxes, transaction scoreboards.

```systemverilog
int q[$];                 // Declaration
q.push_back(10);          // q = {10}
q.push_back(20);          // q = {10, 20}
q.push_front(5);          // q = {5, 10, 20}
int val = q.pop_back();   // val = 20, q = {5, 10}
```

## 3. Associative Arrays
Associative arrays are essentially hash maps or dictionaries. They allocate storage only when an element is written to it. They use a specific data type as an index (key).

*   **Syntax:** Brackets containing index type `[index_type]`
*   **Methods:** `exists()`, `first()`, `next()`, `delete()`
*   **Use Case:** Modeling sparse memory (e.g., a 4GB memory where you only write to 5 addresses).

```systemverilog
// Array of ints, indexed by 32-bit addresses
int memory[bit[31:0]];

memory[32'h0000_1000] = 32'hDEADBEEF;
memory[32'hFFFF_FFF0] = 32'h12345678;

if (memory.exists(32'h0000_1000)) begin
  $display("Value exists!");
end
```
