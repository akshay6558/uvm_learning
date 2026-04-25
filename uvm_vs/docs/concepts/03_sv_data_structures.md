# Concept 03: SystemVerilog Data Structures

SystemVerilog introduces several advanced data structures that are incredibly useful for verification tasks like keeping track of transactions in scoreboards or generating random payloads.

## 1. Dynamic Arrays
Arrays whose size can be set or changed at runtime. Useful when the amount of data (like a burst payload) isn't known at compile time.

```systemverilog
int d_array[];             // Declaration
d_array = new[5];          // Allocate 5 elements
d_array = '{1, 2, 3, 4, 5}; // Initialization
d_array = new[10](d_array); // Resize to 10, keeping old elements
$display("Size: %0d", d_array.size()); // Methods
```

## 2. Queues
Queues are variable-size arrays that can grow and shrink dynamically. They are optimized for adding/removing elements from the front and back, making them perfect for FIFOs or transaction lists in UVM drivers/monitors.

```systemverilog
int q[$];                  // Declaration
q.push_back(10);           // Add to end
q.push_front(20);          // Add to start
int val = q.pop_back();    // Remove and return from end
val = q.pop_front();       // Remove and return from start
q.insert(1, 30);           // Insert at index 1
q.delete(1);               // Delete at index 1
```

## 3. Associative Arrays
Arrays that use non-contiguous indices or different data types as keys (like strings or enums). Perfect for sparse memory modeling or scoreboards (where the key might be a transaction ID).

```systemverilog
// Array of ints, indexed by string
int assoc_arr[string];

assoc_arr["apples"] = 5;
assoc_arr["oranges"] = 10;

// Iterating
if (assoc_arr.exists("apples")) begin
  $display("Apples: %0d", assoc_arr["apples"]);
end

// Iterating over all elements
string key;
if (assoc_arr.first(key)) begin
  do begin
    $display("Key: %s, Value: %0d", key, assoc_arr[key]);
  end while (assoc_arr.next(key));
end
```
