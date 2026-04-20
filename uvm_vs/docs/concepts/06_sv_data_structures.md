# Concept 6: SystemVerilog Data Structures

SystemVerilog provides several advanced data structures beyond simple arrays, which are heavily used in testbenches (especially in scoreboards, sequencers, and monitors).

## 1. Dynamic Arrays

Arrays whose size is determined at runtime using the `new[]` operator.

```systemverilog
int my_da[];           // Declaration
my_da = new[5];        // Allocation (size 5)
my_da = new[10](my_da);// Resize to 10, keeping old elements
my_da.size();          // Returns current size
my_da.delete();        // Clears the array
```

## 2. Queues

Variable-size, ordered collections. Elements can be added or removed from anywhere, but it's most efficient at the front/back. Extremely useful for FIFOs and scoreboards.

```systemverilog
int my_q[$];             // Declaration
my_q.push_back(10);      // Add to end
my_q.push_front(5);      // Add to front
int val = my_q.pop_back(); // Remove and return from end
my_q.insert(1, 20);      // Insert '20' at index 1
my_q.delete(1);          // Delete element at index 1
my_q = {};               // Clear queue
```

## 3. Associative Arrays

Also known as dictionaries or hash maps. Elements are accessed via a sparse index (key) of any type. Excellent for modeling large memories or scoreboards where transactions are tracked by an ID.

```systemverilog
int mem[int];            // Associative array with int key and int value
int str_map[string];     // Associative array with string key

mem[32'hFFFF_0000] = 5;  // Assign value 5 to address FFFF_0000
if (mem.exists(32'hFFFF_0000)) // Check if key exists
  $display("Found!");

str_map["AXI_WRITE"] = 1;
str_map.delete("AXI_WRITE");   // Remove entry
```

## Array Methods (Locator/Reduction)

SystemVerilog provides powerful built-in methods for searching and manipulating arrays and queues:

*   **`find(x) with (condition)`:** Returns all elements satisfying the condition.
*   **`find_index(x) with (condition)`:** Returns indices of elements satisfying the condition.
*   **`sum()`:** Sum of all elements.
*   **`sort() / rsort()`:** Sort ascending/descending.
*   **`unique()`:** Returns unique elements.

```systemverilog
int q[$] = {1, 2, 3, 4, 5};
int res[$];

res = q.find(x) with (x > 3); // res is {4, 5}
int total = q.sum();          // total is 15
```
