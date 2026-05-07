# Concept 0a: SystemVerilog OOP Basics

## Object-Oriented Programming in SV
SystemVerilog introduces OOP to hardware verification, allowing for reusable, scalable, and manageable testbenches (the core of UVM).

### 1. Classes and Objects
- **Class:** A blueprint defining properties (variables) and methods (functions/tasks).
- **Object:** An instance of a class allocated in memory.
- **Handle:** A pointer to an object.

```systemverilog
class Packet;
  int id;       // Property

  function new(int id_val); // Constructor
    id = id_val;
  endfunction
endclass

Packet pkt;      // Handle declaration
pkt = new(1);    // Object creation and assignment
```

### 2. Inheritance
Creating a new class (derived/child) based on an existing class (base/parent).
- Uses the `extends` keyword.
- Allows overriding methods and adding new properties.
- Use `super.new()` to call the parent's constructor.

```systemverilog
class EthernetPacket extends Packet;
  logic [31:0] mac;

  function new(int id, logic [31:0] m);
    super.new(id);
    mac = m;
  endfunction
endclass
```

### 3. Polymorphism
The ability of different objects to respond to the same method call in their own way.
- Requires methods to be declared as `virtual` in the base class.
- Allows a base class handle to point to a derived class object, calling the derived class's overridden method.

```systemverilog
class Base;
  virtual function void display(); $display("Base"); endfunction
endclass

class Derived extends Base;
  virtual function void display(); $display("Derived"); endfunction
endclass

Base b_handle;
Derived d_obj = new();
b_handle = d_obj;
b_handle.display(); // Prints "Derived" because display() is virtual
```
