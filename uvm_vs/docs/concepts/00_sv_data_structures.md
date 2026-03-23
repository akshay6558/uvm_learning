# Concept 0: SystemVerilog Data Structures

## Why Use Advanced Data Structures?

Verification testbenches require flexible, dynamic memory management. SystemVerilog provides structures that can resize at runtime and store varying amounts of data.

### Key Types

#### 1. Static Arrays
- Fixed size, allocated at compile time.
- Useful for representing fixed-size hardware memories.
- Ex: `int my_array[10];`

#### 2. Dynamic Arrays
- Resizable arrays, allocated at runtime.
- Use `new[]` to allocate memory.
- Great for variable-length data payloads (e.g., an ethernet packet).

```systemverilog
int dyn_arr[];
dyn_arr = new[5];           // Allocate 5 elements
dyn_arr = new[10](dyn_arr); // Resize to 10, keep old data
dyn_arr.delete();           // Free memory
```

#### 3. Queues
- Variable-size, ordered collections.
- Best for FIFOs, modeling scoreboards, and storing sequences of items.
- Automatically grow/shrink without explicit `new[]`.

```systemverilog
int my_q[$];                // Declaration
my_q.push_back(10);         // Add to end
my_q.push_front(5);         // Add to front
int val = my_q.pop_front(); // Remove and return from front
```

**Common Queue Methods:**
- `.size()`
- `.insert(index, value)`
- `.delete(index)` or `.delete()` (all)

#### 4. Associative Arrays
- Sparse arrays using a key-value pair mapping.
- Useful for modeling large memories (e.g., 4GB RAM) without allocating all 4GB. Memory is allocated only when a location is accessed.

```systemverilog
int memory[int];            // Key: int, Value: int
memory[32'h1000] = 55;      // Only allocates memory for this key
memory[32'h2000] = 66;

if (memory.exists(32'h1000))
  $display("Value exists!");
```

**Common Associative Array Methods:**
- `.exists(index)`
- `.first(index)`
- `.next(index)`
- `.delete(index)`

## Comparison

| Feature | Dynamic Array | Queue | Associative Array |
| :--- | :--- | :--- | :--- |
| **Size** | Set explicitly via `new[]` | Automatic | Automatic |
| **Access** | Contiguous index (0 to N) | Contiguous index (0 to N) | Sparse, custom keys (strings, classes, etc.) |
| **Use Case** | Variable payloads | FIFOs, lists | Large memories, hash maps |
| **Resizing** | Manual `new[]` | Fast (push/pop) | Implicit |

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1. Associative arrays can use custom keys like strings (`int scores[string];`), which makes them very powerful.
