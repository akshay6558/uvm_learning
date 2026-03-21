# SystemVerilog Data Structures

SystemVerilog provides powerful dynamic data structures that are heavily used in UVM for storing and manipulating transactions, managing memory models, and keeping track of state.

## 1. Dynamic Arrays

Dynamic arrays are one-dimensional arrays whose size can be set or changed at runtime. They are useful when you need an array but don't know the exact size until execution.

*   **Declaration:** Uses empty brackets `[]`.
*   **Initialization:** Must be allocated using the `new[]` operator before use.
*   **Resizing:** Can be resized, optionally preserving existing data.

```systemverilog
int my_dyn_array[]; // Declaration

initial begin
  my_dyn_array = new[5]; // Allocate space for 5 integers
  foreach (my_dyn_array[i]) begin
    my_dyn_array[i] = i * 10;
  end
  $display("Size: %0d", my_dyn_array.size());

  // Resize to 10 elements, preserving the original 5
  my_dyn_array = new[10](my_dyn_array);

  // Free memory
  my_dyn_array.delete();
end
```

## 2. Queues

Queues are variable-size, ordered collections of homogeneous elements. They are incredibly versatile and act like dynamic arrays but with built-in methods for adding and removing elements from anywhere in the queue (like push/pop in a FIFO or LIFO). They do *not* need the `new[]` operator.

*   **Declaration:** Uses `[$]`.
*   **Common Methods:**
    *   `push_back(val)` / `push_front(val)`
    *   `pop_back()` / `pop_front()`
    *   `insert(index, val)`
    *   `delete(index)` (or just `delete()` to clear the whole queue)
    *   `size()`

```systemverilog
int q[$];

initial begin
  q.push_back(10); // q: {10}
  q.push_back(20); // q: {10, 20}
  q.push_front(5); // q: {5, 10, 20}

  $display("First element: %0d", q.pop_front()); // Removes and returns 5. q: {10, 20}

  q.insert(1, 15); // Insert 15 at index 1. q: {10, 15, 20}

  q.delete();      // Clear the queue
end
```
**Use Case in UVM:** Queues are the standard data structure for FIFOs, storing expected transactions in scoreboards, and holding sequences of items.

## 3. Associative Arrays

Associative arrays are essentially hash tables or dictionaries. They do not have a contiguous memory layout. Instead, they map a unique *key* to a *value*. This makes them ideal for modeling large, sparse memories where allocating a static array for the entire address space would be impossible.

*   **Declaration:** `data_type array_name [index_type];`
*   **Common Methods:**
    *   `exists(key)`: Checks if a key is present.
    *   `first(ref key)`, `next(ref key)`, `prev(ref key)`, `last(ref key)`: For iterating.
    *   `delete(key)`

```systemverilog
// Array of 32-bit data, indexed by 32-bit addresses
bit [31:0] memory_map [int];

initial begin
  // Write data to specific addresses
  memory_map[32'h1000] = 32'hDEADBEEF;
  memory_map[32'h2000] = 32'hCAFEBABE;

  // Read data
  if (memory_map.exists(32'h1000)) begin
    $display("Data at 0x1000: %h", memory_map[32'h1000]);
  end else begin
    $display("Address 0x1000 uninitialized!");
  end

  // Iterating through an associative array
  begin
    int key;
    if (memory_map.first(key)) begin
      do begin
        $display("Address: %h, Data: %h", key, memory_map[key]);
      end while (memory_map.next(key));
    end
  end
end
```
**Use Case in UVM:** Excellent for modeling memory or register maps in a testbench, or for keeping track of transactions by a unique ID (e.g., matching out-of-order AXI responses to their requests).
