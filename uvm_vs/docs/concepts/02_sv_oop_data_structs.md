# Concept 2: SystemVerilog OOP & Data Structures

## Object-Oriented Programming (OOP) in SV

SystemVerilog introduced OOP to handle complex verification environments. Unlike Verilog modules which are static, classes allow dynamic creation of objects.

### Core OOP Concepts
1.  **Class:** A blueprint containing properties (variables) and methods (tasks/functions).
2.  **Object:** An instance of a class.
3.  **Handle:** A pointer to an object (similar to references in Java/C++).
4.  **Inheritance:** Creating a new class (child) from an existing class (parent) using `extends`.
5.  **Polymorphism:** The ability of a child class to override a parent class method. SV requires the `virtual` keyword for this.

```systemverilog
class BasePacket;
  int id;
  virtual function void print();
    $display("BasePacket ID: %0d", id);
  endfunction
endclass

class ExtendedPacket extends BasePacket;
  int length;
  function void print(); // Overrides parent's print
    $display("ExtendedPacket ID: %0d, Length: %0d", id, length);
  endfunction
endclass
```

## Data Structures

SystemVerilog provides powerful dynamic data structures, crucial for UVM.

### 1. Queues
Dynamically sized arrays with push/pop operations at both ends. Perfect for FIFOs and storing transactions.

```systemverilog
int my_queue[$];           // Declaration
my_queue.push_back(10);    // Add to back
my_queue.push_front(5);    // Add to front
int val = my_queue.pop_front(); // Remove from front
```

### 2. Dynamic Arrays
Arrays whose size can be set at runtime using `new[]`. Good when size is known during execution but not compile time.

```systemverilog
int dyn_arr[];             // Declaration
dyn_arr = new[5];          // Allocation
```

### 3. Associative Arrays
Hash maps / dictionaries. Accessed via a key rather than a sequential index. Excellent for sparse memory modeling (like AXI memory).

```systemverilog
int mem[int];              // Key is int, Value is int
mem[32'hFFFF_0000] = 55;   // Sparse allocation
```
