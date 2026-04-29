# SystemVerilog Data Structures

SystemVerilog introduces several advanced data structures beyond standard Verilog arrays, perfectly suited for verification tasks.

## 1. Dynamic Arrays
Size is set at runtime using the `new[]` operator. Ideal when you don't know the exact size needed at compile time.

```systemverilog
int my_array[];
my_array = new[10]; // Allocate 10 elements
```

## 2. Queues
Variable-size, ordered collections. Extremely fast at inserting and deleting from the front (`push_front`/`pop_front`) and back (`push_back`/`pop_back`). Used extensively for FIFOs and storing transactions.

```mermaid
graph LR
    Push_Front --> |Data| Q1[Queue]
    Q1 --> |Data| Pop_Back
    Push_Back --> |Data| Q1
    Q1 --> |Data| Pop_Front
```

## 3. Associative Arrays
Key-value pairs, where the index can be a sparse integer or even a string. Perfect for modeling large memory maps or hash tables without allocating huge amounts of memory.

```mermaid
graph TD
    Key1["Addr: 0x4000"] --> Val1["Data: 0xDEADBEEF"]
    Key2["Addr: 0x8000"] --> Val2["Data: 0xCAFEBABE"]
    Key3["Addr: 0xF000"] --> Val3["Data: 0x00000000"]

    style Key1 fill:#f9f,stroke:#333,stroke-width:2px
    style Key2 fill:#f9f,stroke:#333,stroke-width:2px
    style Key3 fill:#f9f,stroke:#333,stroke-width:2px
```

### Practice Files
*   `phase0_sv_foundation/sv_data_structures.sv`
