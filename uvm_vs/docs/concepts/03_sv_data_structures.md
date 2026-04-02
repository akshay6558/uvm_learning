# Concept 3: SystemVerilog Data Structures

SystemVerilog provides several advanced data structures beyond standard static arrays.

## 1. Dynamic Arrays

Dynamic arrays are useful when the size of the array is not known at compile time but becomes known during execution. They are contiguous in memory.

- **Declaration:** `int my_arr[];`
- **Allocation:** `my_arr = new[5];`
- **Resizing (Preserving Data):** `my_arr = new[10](my_arr);`

```mermaid
block-beta
  columns 6
  space
  block:dyn_arr
    A["0"] B["1"] C["2"] D["..."] E["N-1"]
  end
  space
```

## 2. Queues

Queues are like variable-size arrays that can grow and shrink automatically. They are highly efficient for adding/removing items at the front or back (like FIFOs or LIFOs).

- **Declaration:** `int my_q[$];`
- **Common Methods:**
  - `push_back(val)`, `push_front(val)`
  - `pop_back()`, `pop_front()`
  - `insert(index, val)`, `delete(index)`

```mermaid
graph LR
    subgraph "Queue Operations"
        direction LR
        Front["Front (Index 0)"]
        Back["Back (Index N)"]

        Item1[Item]
        Item2[Item]
        Item3[Item]

        Front --> Item1
        Item1 --> Item2
        Item2 --> Item3
        Item3 --> Back

        PushF[push_front] -.-> Front
        PopF[pop_front] -.-> Front

        PushB[push_back] -.-> Back
        PopB[pop_back] -.-> Back
    end
```

## 3. Associative Arrays

Associative arrays are like dictionaries or hash maps. They are used for sparse memory modeling where you don't want to allocate a massive array when you only need a few specific addresses. They do not have a contiguous layout.

- **Declaration:** `data_type array_name [index_type];`
- **Example:** `logic [31:0] mem [logic [31:0]];` (32-bit data indexed by 32-bit address)
- **Common Methods:**
  - `exists(index)`: Checks if an entry exists at the index.
  - `first(index)`, `next(index)`: Used for custom iteration.

```mermaid
graph TD
    subgraph "Associative Array (Sparse Memory)"
        Key1["Key: 32'h0000_1000"] --> Val1["Value: 32'hDEAD_BEEF"]
        Key2["Key: 32'h0000_2000"] --> Val2["Value: 32'hCAFE_BABE"]
        Key3["Key: 32'hFFFF_FFF0"] --> Val3["Value: 32'h0000_0001"]

        Note["Vast empty address space between keys is NOT allocated!"]
    end
```
