# Concept 3: SystemVerilog Data Structures

SystemVerilog provides several advanced data structures essential for verification, particularly when dealing with scoreboards, reference models, and dynamic transaction tracking.

## 1. Dynamic Arrays
Arrays whose size can be set or changed at runtime. Useful when you don't know the exact size needed at compile time.

- **Declaration**: `data_type array_name [];`
- **Allocation**: `array_name = new[size];`

```systemverilog
int dyn_arr[];
initial begin
  dyn_arr = new[5]; // Allocate 5 elements
  foreach(dyn_arr[i]) dyn_arr[i] = i * 2;

  dyn_arr = new[10](dyn_arr); // Resize to 10, keep old data!
end
```

## 2. Queues
Variable-size, ordered collections. Think of them as linked lists or FIFOs. They are heavily used in **Scoreboards** and **Drivers** to store pending transactions.

- **Declaration**: `data_type queue_name [$];`
- No `new()` required!

### Common Methods:
- `push_back(val)`: Add to end
- `push_front(val)`: Add to start
- `pop_front()`: Remove and return first item
- `pop_back()`: Remove and return last item
- `size()`: Number of elements
- `insert(index, val)`
- `delete(index)` or `delete()` (clears all)

```systemverilog
int q[$];
initial begin
  q.push_back(10); // q = {10}
  q.push_back(20); // q = {10, 20}
  $display(q.pop_front()); // Prints 10. q = {20}
end
```

## 3. Associative Arrays
Key-value pairs. Think of them as hash maps or dictionaries in other languages. Excellent for modeling **huge memory maps** where you only want to store the addresses actually accessed.

- **Declaration**: `data_type array_name [key_type];`

```mermaid
graph LR
    A[Key: 32'hFFFF_0000] --> B(Value: 8'hA5)
    C[Key: 32'h0000_0004] --> D(Value: 8'h00)
    E[Sparse Memory Model]
```

```systemverilog
bit [7:0] memory [int]; // Key is int, value is 8-bit

initial begin
  memory[32'h1000] = 8'hAA;
  memory[32'h2000] = 8'hBB;

  if (memory.exists(32'h1000))
    $display("Data at 1000: %0h", memory[32'h1000]);

  memory.delete(32'h1000); // Remove entry
end
```

## Why is this important for UVM?
- **Queues**: Storing `uvm_sequence_item` objects in a scoreboard waiting to be compared.
- **Associative Arrays**: Perfect for implementing an AXI Slave memory model.
- **Dynamic Arrays**: Useful for generating burst payloads of random sizes.

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.