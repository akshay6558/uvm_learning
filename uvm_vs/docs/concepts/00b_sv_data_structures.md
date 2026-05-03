# Concept 00b: Data Structures in SystemVerilog

SystemVerilog introduces dynamic data structures essential for verification, where the size of data often changes at runtime.

## 1. Queues
Queues are dynamic, continuous arrays that can grow or shrink. They are heavily used in scoreboards and monitors to store transactions.
* **Syntax**: `int my_q[$];`
* **Methods**: `push_back()`, `push_front()`, `pop_back()`, `pop_front()`, `insert()`, `delete()`.

```mermaid
block-beta
  columns 5
  space space "Queue Memory" space space
  block:q:5
    "Front (pop_front/push_front)" "Data 1" "Data 2" "Data 3" "Back (pop_back/push_back)"
  end
```

## 2. Dynamic Arrays
Dynamic arrays are contiguous memory blocks whose size is set at runtime. Useful for storing packets of varying lengths.
* **Syntax**: `byte payload[];`
* **Allocation**: `payload = new[100];`

## 3. Associative Arrays
Associative arrays map a key of any type (like a string or a huge address) to a value. They are implemented as hash tables or trees. Excellent for sparse memories (e.g., modeling a 4GB memory without allocating 4GB).
* **Syntax**: `int mem[bit [31:0]];` or `string dictionary[string];`
* **Methods**: `exists()`, `first()`, `next()`, `delete()`.

```mermaid
graph LR
    A[Key: 32'h0000_1000] --> B(Value: 8'hFF)
    C[Key: 32'hF000_2000] --> D(Value: 8'h00)
    E[Key: "apple"] --> F(Value: 100)
```
