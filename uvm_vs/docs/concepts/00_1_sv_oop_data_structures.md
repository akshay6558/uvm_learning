# SystemVerilog Basics: OOP & Data Structures

## 1. Object-Oriented Programming (OOP) in SV

SystemVerilog extends Verilog by adding Object-Oriented Programming, essential for modern verification environments like UVM.

### Classes and Objects
- **Class:** A blueprint or template. It defines properties (variables) and methods (functions/tasks).
- **Object:** An instance of a class. It is created in memory during runtime.
- **Handle:** A pointer to an object. In SV, you don't manipulate objects directly; you use handles.

```systemverilog
class Packet;
  rand bit [31:0] addr;
  rand bit [31:0] data;

  function new(); // Constructor
    addr = 0;
    data = 0;
  endfunction

  function void print();
    $display("Addr: %0h, Data: %0h", addr, data);
  endfunction
endclass

// Usage
Packet p1;           // p1 is a handle, initially null
p1 = new();          // Creates an object and assigns handle
```

### Inheritance and Polymorphism
- **Inheritance:** Creating a new class (derived/child) based on an existing class (base/parent), inheriting its properties and methods.
- **Polymorphism:** The ability of a virtual method to behave differently based on the actual object type it points to, not just the handle type.

```mermaid
classDiagram
    class Transaction {
        +bit [31:0] addr
        +virtual print()
    }
    class ReadTransaction {
        +bit [31:0] rdata
        +virtual print()
    }
    class WriteTransaction {
        +bit [31:0] wdata
        +virtual print()
    }
    Transaction <|-- ReadTransaction
    Transaction <|-- WriteTransaction
```

**Virtual Methods:** Use the `virtual` keyword to enable polymorphism. When a parent handle points to a child object, calling a virtual method will execute the *child's* method.

---

## 2. Data Structures

SV introduces several advanced data structures for verification.

### Queues
Dynamic arrays that support quick insertion and deletion at both ends. Very common in scoreboards.

```systemverilog
int my_queue[$];
my_queue.push_back(10);  // Add to end
my_queue.push_front(5);  // Add to front
int val = my_queue.pop_back(); // Remove from end
```

### Dynamic Arrays
Arrays whose size can be set or changed at runtime.

```systemverilog
int dyn_arr[];
dyn_arr = new[5]; // Allocate 5 elements
dyn_arr = new[10](dyn_arr); // Resize to 10, keep old data
```

### Associative Arrays
Arrays that use a key (like a dictionary/hash map) instead of a sequential index. Excellent for sparse memories.

```systemverilog
int assoc_arr[string]; // String key
assoc_arr["addr_0"] = 32'hAABB;
if (assoc_arr.exists("addr_0")) begin
  $display(assoc_arr["addr_0"]);
end
```
