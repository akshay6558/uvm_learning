# SystemVerilog Data Structures

SystemVerilog provides several flexible data structures useful for verification.

## 1. Dynamic Arrays

Arrays whose size can be determined and changed at runtime. Good for storing variable-length payloads.

```systemverilog
int dyn_arr[];           // Declaration
dyn_arr = new[5];        // Allocation
dyn_arr = new[10](dyn_arr); // Resize while keeping old elements
```

## 2. Queues

Grow and shrink automatically. Optimized for adding/removing elements from both ends. Perfect for scoreboards and FIFOs.

```systemverilog
int q[$];                // Declaration
q.push_back(1);          // Add to end
q.push_front(0);         // Add to front
int val = q.pop_back();  // Remove from end
```

## 3. Associative Arrays

Hash tables/Dictionaries. Useful for modeling sparse memory where allocating a massive contiguous array is impossible.

```systemverilog
int mem[int];            // Declaration: int value, int key
mem[32'hFFFF_0000] = 5;  // Sparse allocation
if (mem.exists(32'hFFFF_0000)) ...
```
