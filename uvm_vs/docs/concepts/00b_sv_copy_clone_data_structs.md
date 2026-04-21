# Concept 00b: Copy, Clone, and Data Structures

## Shallow vs. Deep Copy

When you have objects containing handles to other objects, copying them correctly is crucial to avoid unintended side effects.

### Shallow Copy

A shallow copy (`obj2 = new obj1`) copies all top-level properties. However, if `obj1` contains a handle to another object (e.g., a payload), only the *handle* is copied. Both `obj1` and `obj2` will point to the *exact same payload object in memory*.

```mermaid
graph LR
    subgraph "Shallow Copy"
        P1[Packet 1] --> ID1[id = 10]
        P1 --> H1[payload handle]

        P2[Packet 2] --> ID2[id = 10]
        P2 --> H2[payload handle]

        H1 --> Payload((Payload Object\\ndata=100))
        H2 --> Payload
    end
```

### Deep Copy

A deep copy must be explicitly implemented (usually via a `copy()` function). It allocates *new* memory for all nested objects, ensuring complete independence.

```mermaid
graph LR
    subgraph "Deep Copy"
        P1_D[Packet 1] --> ID1_D[id = 10]
        P1_D --> H1_D[payload handle]
        H1_D --> Payload1((Payload Object 1\\ndata=100))

        P3_D[Packet 3] --> ID3_D[id = 10]
        P3_D --> H3_D[payload handle]
        H3_D --> Payload2((Payload Object 2\\ndata=100))
    end
```

## SystemVerilog Data Structures

1.  **Queues (`[$]`):** Variable size, fast insertion/deletion at ends (`push_back`, `pop_front`). Used for FIFOs, scoreboards.
2.  **Dynamic Arrays (`[]`):** Sized at runtime using `new[size]`. Good for variable-length packets where the size is known at generation time.
3.  **Associative Arrays (`[key_type]`):** Sparse memory allocation. Indexed by any type (int, string, class). Excellent for modeling sparse memories or scoreboards using IDs as keys.
