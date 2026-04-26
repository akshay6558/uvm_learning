# SystemVerilog Object-Oriented Programming (OOP) & Data Structures

## 1. Object-Oriented Programming (OOP) in SystemVerilog

OOP is the backbone of UVM. Understanding how classes, inheritance, and polymorphism work is crucial for building scalable verification environments.

### Classes and Objects
- **Class:** A blueprint that defines properties (variables) and methods (tasks/functions).
- **Object:** An instance of a class, allocated in memory using the `new()` constructor.
- **Handle:** A pointer to an object. In SystemVerilog, variables of a class type are handles.

```systemverilog
class Transaction;
  rand bit [31:0] addr;
  rand bit [31:0] data;

  function void print();
    $display("Addr: %0h, Data: %0h", addr, data);
  endfunction
endclass

// Usage
Transaction tr;       // Handle declared, points to null
tr = new();           // Object created, handle points to it
```

### Inheritance
- Allows creating a new class (subclass/child) from an existing class (superclass/parent).
- The child inherits properties and methods from the parent and can add its own or override existing ones.
- Keyword: `extends`

```systemverilog
class ReadTransaction extends Transaction;
  bit is_read = 1;

  // Method overriding
  function void print();
    super.print(); // Call parent method
    $display("Is Read: %0b", is_read);
  endfunction
endclass
```

### Polymorphism
- The ability to treat an object of a child class as an object of its parent class.
- Requires `virtual` methods. A virtual method defined in a base class will be overridden by a matching method in a derived class, even when accessed through a base class handle.

```systemverilog
class Base;
  virtual function void display();
    $display("Base Class");
  endfunction
endclass

class Derived extends Base;
  function void display();
    $display("Derived Class");
  endfunction
endclass

// Usage
Base b_handle;
Derived d_obj = new();
b_handle = d_obj;     // Assign derived object to base handle
b_handle.display();   // Prints "Derived Class" because method is virtual
```

---

## 2. SystemVerilog Data Structures

SystemVerilog provides advanced data structures that are heavily used in testbenches for tracking transactions, storing expected data, and managing scoreboards.

### Dynamic Arrays
- Arrays whose size can be set or changed during runtime.
- Useful when the size of data is not known at compile time.
- Declaration: `type name[]`
- Initialization: `name = new[size]`

```systemverilog
int dyn_arr[];
dyn_arr = new[5];      // Allocate 5 elements
dyn_arr = new[10](dyn_arr); // Resize to 10, keep old values
dyn_arr.delete();      // Free memory
```

### Queues
- Variable-size, ordered collections of homogeneous elements.
- Support efficient insertion and deletion at both ends and anywhere in the middle.
- Ideal for FIFOs, scoreboards, and transaction tracking.
- Declaration: `type name[$]`

```systemverilog
int q[$] = {1, 2, 3};
q.push_back(4);    // q = {1, 2, 3, 4}
q.push_front(0);   // q = {0, 1, 2, 3, 4}
int val = q.pop_front(); // val = 0, q = {1, 2, 3, 4}
```

### Associative Arrays
- Arrays where elements are accessed using an index of a specified type (like a dictionary or hash map).
- The size is dynamic, and memory is only allocated when an element is written.
- Excellent for sparse memories or associative lookups (e.g., using an address as the index).
- Declaration: `type name[index_type]`

```systemverilog
int mem[int];        // Associative array with int index
mem[32'h1000] = 55;
mem[32'h2000] = 88;

if (mem.exists(32'h1000))
  $display("Value: %0d", mem[32'h1000]);
```
