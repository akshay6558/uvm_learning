# Concept 3: SystemVerilog Data Structures

SystemVerilog introduces several advanced data structures crucial for verification.

## 1. Dynamic Arrays
Arrays whose size can be set or changed at runtime using the `new[]` constructor. Useful when the number of elements is not known at compile time.

```systemverilog
int dyn_arr[]; // Declaration

initial begin
  dyn_arr = new[5]; // Allocate 5 elements
  dyn_arr = new[10](dyn_arr); // Resize to 10, keeping old elements
end
```

## 2. Queues
Variable-size, ordered collections of homogeneous elements. They grow and shrink automatically. Excellent for modeling FIFOs or scoreboards.

```mermaid
block-beta
  columns 6
  space
  A["[0]"]
  B["[1]"]
  C["[2]"]
  D["[3]"]
  space
  PushFront("push_front()") --> A
  PushBack("push_back()") --> D
  A --> PopFront("pop_front()")
  D --> PopBack("pop_back()")
```

```systemverilog
int q[$]; // Declaration

initial begin
  q.push_back(10); // q = {10}
  q.push_front(20); // q = {20, 10}
  $display(q.pop_back()); // Prints 10, q = {20}
end
```

## 3. Associative Arrays
Hash tables that store key-value pairs. Ideal for modeling large sparse memory maps where allocating a full array would be inefficient.

```mermaid
xychart-beta
    title "Sparse Memory Mapping using Associative Array"
    x-axis ["0x00", "0x10", "0x1000", "0x2000", "0xFFFF"]
    y-axis "Data Value" 0 --> 255
    bar [128, 64, 255, 10, 0]
```

```systemverilog
bit [7:0] mem[int]; // Associative array with int key and 8-bit value

initial begin
  mem[32'h0000_1000] = 8'hFF;
  mem[32'hFFFF_0000] = 8'hAA;

  if (mem.exists(32'h0000_1000))
    $display("Data at 0x1000: %0h", mem[32'h0000_1000]);
end
```

## 4. Structs and Enums

### Structs
Group multiple variables of different types under a single name. `packed` structs map directly to bits (useful for hardware modeling), while `unpacked` structs are standard software-like structs.

```systemverilog
typedef struct packed {
  bit [7:0] addr;
  bit [31:0] data;
  bit write_en;
} pkt_s;
```

### Enums
Defines a set of named integer constants, making code more readable.

```systemverilog
typedef enum logic [1:0] {
  IDLE = 2'b00,
  READ = 2'b01,
  WRITE = 2'b10
} state_e;
```
