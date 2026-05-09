# Concept 6: SystemVerilog Data Structures

## Dynamic Arrays
Unlike fixed-size arrays, dynamic arrays are sized at runtime using `new[]`.

```systemverilog
int d_array[];       // Declaration
d_array = new[5];    // Allocation
d_array.size();      // Returns 5
d_array.delete();    // Clears the array
```

## Queues
Queues are variable-size, ordered collections. They are heavily used in UVM for storing transactions (e.g., in monitors and scoreboards).

```systemverilog
int q[$];            // Declaration
q.push_back(10);     // Adds to end
q.push_front(5);     // Adds to front
int val = q.pop_front(); // Removes and returns front element
q.delete();          // Empties the queue
```

## Associative Arrays
Useful for sparse memory modeling. They use a key-value pair structure.

```systemverilog
int assoc_array[int]; // Key is int, value is int
assoc_array[32'h1000] = 55;
if (assoc_array.exists(32'h1000)) begin
  $display("Key exists!");
end
```
