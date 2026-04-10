# SystemVerilog Data Structures

SystemVerilog provides powerful data structures, particularly dynamic arrays, associative arrays, and queues, which are essential for verification.

## 1. Dynamic Arrays

Useful when the size of the array is not known at compile time but is fixed once allocated.

```mermaid
block-beta
  columns 5
  space space space space space
  block:array
    A1["[0]"] A2["[1]"] A3["[2]"] A4["..."] An["[n-1]"]
  end
  style array fill:#e1f5fe,stroke:#0288d1
```

```systemverilog
int dyn_arr[]; // Declaration
dyn_arr = new[5]; // Allocation
dyn_arr = '{1, 2, 3, 4, 5}; // Initialization
```

## 2. Associative Arrays

Useful for sparse memory modeling. They use a key-value pair, similar to dictionaries or hash maps in other languages.

```mermaid
graph LR
    subgraph Associative Array
    K1[Key: 32'h0000_1000] --> V1[Value: 8'hAA]
    K2[Key: 32'hFFFF_E000] --> V2[Value: 8'h55]
    end
```

```systemverilog
int assoc_arr[int]; // Associative array with int key and int value
assoc_arr[32'h1000] = 55;
assoc_arr[32'h2000] = 88;

if (assoc_arr.exists(32'h1000)) begin
  // ...
end
```

## 3. Queues

Queues are dynamic, resizeable arrays that support push and pop operations from both ends. They are incredibly useful for scoreboards, FIFOs, and transaction buffers.

```mermaid
graph LR
    PushFront[push_front] --> Q[Q: | 5 | 2 | 8 | 1 |]
    Q --> PopFront[pop_front]
    PushBack[push_back] --> Q
    Q --> PopBack[pop_back]
```

```systemverilog
int q[$]; // Declaration
q.push_back(10);
q.push_front(5);
int val = q.pop_back();
```

## 4. Array Methods

SystemVerilog provides built-in methods for array manipulation.

- `sum()`, `product()`, `and()`, `or()`, `xor()`
- `min()`, `max()`, `unique()`
- `find()`, `find_index()`, `find_first()`, `find_last()`

```systemverilog
int arr[] = '{1, 2, 3, 4, 5};
int res[$];

res = arr.find(x) with (x > 3); // res will contain {4, 5}
```
