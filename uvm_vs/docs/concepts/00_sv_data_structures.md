# Concept 0: SystemVerilog Data Structures

SystemVerilog introduces several advanced data structures essential for verification.

## 1. Dynamic Arrays

Arrays whose size can be set or changed at runtime. Useful when the payload size is unknown at compile time.

*   **Declaration:** `int dyn_arr[];`
*   **Allocation:** `dyn_arr = new[10];` (creates 10 elements)
*   **Methods:** `.size()`, `.delete()`

## 2. Queues

Flexible data structures that can grow and shrink automatically. Elements can be added or removed from the front, back, or middle. Extremely useful for scoreboards and transaction FIFOs.

*   **Declaration:** `int q[$];`
*   **Methods:**
    *   `.push_back(val)` / `.push_front(val)`
    *   `.pop_back()` / `.pop_front()`
    *   `.size()`, `.delete()`, `.insert(index, val)`

## 3. Associative Arrays

Also known as dictionaries or hash maps. They use sparse memory allocation and are indexed by a specific data type (not just contiguous integers). Perfect for modeling large memory spaces.

*   **Declaration:** `int mem[bit[31:0]];` (Value type is int, Index type is 32-bit bit vector)
*   **Methods:**
    *   `.exists(index)`: Checks if an entry exists.
    *   `.first(index)` / `.next(index)`: Used for iterating.
    *   `.delete(index)`: Removes an entry.

### Choosing the Right Structure

| Requirement | Best Choice | Example Use Case |
| :--- | :--- | :--- |
| Fixed size | Static Array | Fixed register map |
| Variable size (known at runtime) | Dynamic Array | Variable payload in a packet |
| FIFO/LIFO behavior, frequent resizing | Queue | Transaction scoreboard |
| Sparse memory modeling | Associative Array | RAM/ROM modeling (e.g., AXI Memory) |