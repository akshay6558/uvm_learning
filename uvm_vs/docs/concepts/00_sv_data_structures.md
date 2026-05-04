# Concept: SystemVerilog Data Structures

SystemVerilog introduces dynamic arrays, associative arrays, and queues to complement traditional fixed-size arrays. These are fundamental for tracking transactions, writing scoreboards, and managing memory models.

## Array Types Summary

| Type | Syntax | Best Use Case |
|------|--------|---------------|
| Static Array | `int arr[10];` | Fixed-size collections |
| Dynamic Array| `int arr[];` | Size known at runtime, contiguous |
| Queue | `int q[$];` | FIFO/LIFO, push/pop operations |
| Associative Array | `int mem[int];` | Sparse memory models, lookup tables |

### Visualizing an Associative Array (Memory Map)

Associative arrays are perfect for modeling large memories where you only use sparse addresses.

```mermaid
block-beta
  columns 3
  space:1 MemoryMap:1 space:1

  Addr1["Addr 0x1000"] arrow1["-->"] Data1["Data 0xAA"]
  Addr2["Addr 0x1004"] arrow2["-->"] Data2["Data 0xBB"]
  Addr3["Addr 0x2000"] arrow3["-->"] Data3["Data 0xCC"]
```

## Methods to Know

### Queues
- `q.push_back(val)` / `q.push_front(val)`
- `val = q.pop_back()` / `val = q.pop_front()`
- `q.size()`

### Associative Arrays
- `mem.exists(index)`: Checks if an entry exists at index.
- `mem.first(index)`: Retrieves the first index.
- `mem.next(index)`: Iterates to the next index.
- `mem.delete(index)`: Removes an entry.

## Example

```systemverilog
// Queue Example for Scoreboard
axi_item expected_q[$];
expected_q.push_back(item);

// Associative Array Example for Sparse Memory Model
bit [31:0] memory [bit[31:0]];
memory[32'h1000] = 32'hDEADBEEF;
if (memory.exists(32'h1000)) begin
  // ...
end
```
