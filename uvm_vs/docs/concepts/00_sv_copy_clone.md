# Concept: SystemVerilog Copy vs Clone

## Shallow Copy
Using `new` (e.g. `p2 = new p1;`) creates a shallow copy. Basic properties are copied, but handles to nested objects are simply duplicated (both point to the *same* nested object in memory).

```mermaid
graph LR
    subgraph Memory
        P1[Packet 1]
        P2[Packet 2]
        H[Header Object]
    end
    P1 -- addr: 0xA --> P1
    P2 -- addr: 0xA --> P2
    P1 -- hdr handle --> H
    P2 -- hdr handle --> H
```

## Deep Copy (Custom)
To perform a deep copy, you must write a custom `copy()` function that creates new instances of all nested objects.

```mermaid
graph LR
    subgraph Memory
        P1[Packet 1]
        P2[Packet 2]
        H1[Header Object 1]
        H2[Header Object 2]
    end
    P1 -- addr: 0xA --> P1
    P2 -- addr: 0xA --> P2
    P1 -- hdr handle --> H1
    P2 -- hdr handle --> H2
```
