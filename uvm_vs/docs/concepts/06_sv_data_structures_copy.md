# Concept 6: Data Structures and Copy/Clone Semantics

SystemVerilog provides advanced data structures essential for verification, specifically for storing transactions, managing scoreboards, and tracking state.

## Advanced Data Structures

### 1. Queues
Queues are variable-size, ordered collections. They can grow and shrink dynamically and provide methods like `push_back()`, `pop_front()`, `insert()`, and `delete()`. They are ideal for FIFOs and transaction lists.

```systemverilog
int my_queue[$];
my_queue.push_back(10);
int val = my_queue.pop_front();
```

### 2. Dynamic Arrays
Arrays whose size can be set or changed at runtime using `new[]`. Good for packet payloads where the size is randomized per transaction.

```systemverilog
int dyn_arr[];
dyn_arr = new[5];
```

### 3. Associative Arrays
Arrays that use a non-integer or sparse index (like a string, or a 32-bit address). They are implemented as hash maps or trees. Perfect for modeling large memory spaces (Memory Maps) without allocating the full size.

```systemverilog
int mem_map[int]; // Key is 32-bit int, Value is int
mem_map[32'h1000_A000] = 32'hDEADBEEF;
```

## Memory Map Visualization

```mermaid
block-beta
  columns 3
  space:3
  Addr_1000A000["Key: 0x1000A000"] --> MemoryCell1["Val: 0xDEADBEEF"]
  space
  Addr_2000B000["Key: 0x2000B000"] --> MemoryCell2["Val: 0xCAFEBABE"]
  space:3
```

*(Note: In an associative array, only the populated keys consume memory)*

## Copying Objects: Shallow vs. Deep Copy

When you have a class with properties that are handles to *other* objects, copying becomes complex.

### Shallow Copy
Performed using the `new` operator: `objB = new objA;`
- Copies all primitive variables (ints, bits).
- **CRITICAL:** Copies the *handles* of embedded objects, NOT the objects themselves. Both `objA` and `objB` will point to the *same* embedded object.

### Deep Copy
Must be implemented manually (usually in a `copy()` function).
- Copies all primitive variables.
- Creates `new()` instances for all embedded objects and copies their contents.

```mermaid
flowchart LR
    subgraph Shallow Copy
      A[objA] --> B(Primitive: val)
      A --> C{Handle: nested}
      D[objB] --> B2(Primitive: val)
      D --> C2{Handle: nested}

      C --> E[NestedObject Memory]
      C2 --> E
    end

    subgraph Deep Copy
      A3[objA] --> B3(Primitive: val)
      A3 --> C3{Handle: nested}
      D3[objB] --> B4(Primitive: val)
      D3 --> C4{Handle: nested}

      C3 --> E3[NestedObject Memory 1]
      C4 --> E4[NestedObject Memory 2]
    end
```

### UVM `clone()` Method
UVM provides the `clone()` method, which allocates a new object (`create`) and then copies the contents of the current object (`copy`). `clone()` effectively standardizes deep copy operations across all UVM objects.

## Notes Section:
### Ah-ha moments:
- Shallow copy can lead to nasty bugs where modifying a copy unexpectedly modifies the original because they share nested objects!
