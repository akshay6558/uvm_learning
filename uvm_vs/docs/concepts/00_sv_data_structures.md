# SystemVerilog Data Structures

SystemVerilog introduces several advanced data structures beyond standard Verilog arrays, which are heavily used in UVM for scoreboards, sequences, and memory modeling.

## 1. Dynamic Arrays

Arrays whose size can be set or changed at runtime. Useful when the amount of data is unknown at compile time.

-   **Declaration:** `int my_array[];`
-   **Allocation:** `my_array = new[10];` (Creates 10 elements)
-   **Resizing:** `my_array = new[20](my_array);` (Resizes to 20, keeps old elements)

## 2. Queues

A variable-size, ordered collection. It's essentially a dynamic array that can be easily pushed/popped from both ends. Ideal for FIFOs and transaction lists in UVM.

-   **Declaration:** `int my_queue[$];`
-   **Methods:** `push_back()`, `push_front()`, `pop_back()`, `pop_front()`, `insert()`, `delete()`.

```mermaid
flowchart LR
    A[Data IN] -->|push_back| B[(Queue)]
    B -->|pop_front| C[Data OUT]
    D[Data IN] -->|push_front| B
    B -->|pop_back| E[Data OUT]

    style B fill:#f9f,stroke:#333,stroke-width:2px
```

## 3. Associative Arrays

Also known as hash maps or dictionaries. They allocate storage only when an element is written. They use a key (of any data type) to access a value. Perfect for sparse memory modeling.

-   **Declaration:** `int memory[longint];` (Value is int, Key is longint)
-   **Usage:** `memory[64'hFFFF_0000] = 32'hDEADBEEF;`

## Memory Map Visualization (Associative Array)

```mermaid
block-beta
  columns 2
  Title1["Address (Key)"]:1 Title2["Data (Value)"]:1
  K1["0x0000"]:1 V1["0x11223344"]:1
  K2["0x0004"]:1 V2["0xAABBCCDD"]:1
  Space["... Sparse Gap ..."]:2
  K3["0xFFFF"]:1 V3["0x00000000"]:1
```

## Summary Table

| Feature | Dynamic Array | Queue | Associative Array |
| :--- | :--- | :--- | :--- |
| **Size** | Set at runtime via `new[]` | Variable, changes on push/pop | Variable, changes on write |
| **Access** | Contiguous index | Contiguous index | Non-contiguous Key |
| **Best For** | Payloads, packets | FIFOs, transaction tracking | Sparse memories, scoreboards |
