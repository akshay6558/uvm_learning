# Concept 5: SystemVerilog OOP & Data Structures

## Object-Oriented Programming (OOP) in SV

SystemVerilog introduced classes to build dynamic, reusable verification environments.

### 1. Classes and Objects
- **Class**: A blueprint defining properties (variables) and methods (functions/tasks).
- **Object**: An instance of a class, created using the `new()` constructor.
- **Handle**: A pointer to an object.

```systemverilog
class Transaction;
  rand bit [31:0] addr;
  rand bit [31:0] data;

  function new(bit [31:0] a = 0, bit [31:0] d = 0);
    addr = a;
    data = d;
  endfunction

  virtual function void print();
    $display("Addr: %0h, Data: %0h", addr, data);
  endfunction
endclass
```

### 2. Inheritance and Polymorphism
- **Inheritance**: `extends` creates a child class that inherits from a parent base class.
- **Polymorphism**: A base class handle can point to a child class object. If a method is declared `virtual` in the base class, calling it via the base handle executes the child's overridden version.

```systemverilog
class ReadTransaction extends Transaction;
  rand bit [1:0] resp;

  virtual function void print(); // Overrides parent method
    super.print(); // Calls parent method
    $display("Resp: %0h", resp);
  endfunction
endclass
```

---

## Essential Data Structures

### 1. Dynamic Arrays
Arrays whose size is determined at runtime. Good for variable-size payloads.
- **Syntax**: `bit [7:0] payload[];`
- **Allocation**: `payload = new[10];`
- **Methods**: `size()`, `delete()`

### 2. Queues
Flexible, auto-resizing arrays that allow easy insertion/deletion at both ends. Extremely common for FIFOs and scoreboards.
- **Syntax**: `int my_queue[$];`
- **Methods**:
  - `push_back(val)`, `push_front(val)`
  - `pop_front()`, `pop_back()`
  - `size()`, `delete()`

### 3. Associative Arrays
Arrays that use a key (index) of any type to access elements. They allocate memory sparsely, making them perfect for modeling large memory spaces (e.g., a 4GB address space where only a few bytes are written).
- **Syntax**: `int memory[int];` // Key is int, value is int
- **Methods**: `exists(key)`, `first()`, `next()`, `delete(key)`

```systemverilog
// Associative array example for memory modeling
bit [31:0] mem[bit [31:0]]; // 32-bit data, 32-bit address key

mem[32'hA000_1000] = 32'hDEADBEEF; // Allocates only this specific location
if (mem.exists(32'hA000_1000)) begin
  $display("Data exists!");
end
```
