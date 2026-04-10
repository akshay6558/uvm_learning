# SystemVerilog OOP Basics

Object-Oriented Programming (OOP) in SystemVerilog allows us to create modular, reusable, and scalable testbenches.

## 1. Classes, Objects, and Handles

- **Class:** A blueprint defining properties (variables) and methods (functions/tasks).
- **Object:** An instance of a class residing in memory.
- **Handle:** A pointer to the object.

```mermaid
graph LR
    A[Handle 'h'] -->|Points to| B(Object in Memory)
    B --> C{Properties}
    B --> D{Methods}
```

```systemverilog
class Packet;
  bit [31:0] addr;
  bit [31:0] data;

  function void print();
    $display("Addr: %0h, Data: %0h", addr, data);
  endfunction
endclass

Packet p;      // 'p' is a handle, currently null
p = new();     // 'new()' allocates memory for the object, 'p' now points to it
```

## 2. Inheritance

Inheritance allows a new class (derived class) to inherit properties and methods from an existing class (base class).

```mermaid
classDiagram
    class Transaction {
        +bit addr
        +bit data
        +print()
    }
    class BadTransaction {
        +bit error_inject
        +print()
    }
    Transaction <|-- BadTransaction : Inherits
```

```systemverilog
class BadPacket extends Packet;
  bit inject_error;

  // Overriding base class method
  function void print();
    super.print(); // Call base class print
    $display("Error: %0b", inject_error);
  endfunction
endclass
```

## 3. Polymorphism and Virtual Methods

Polymorphism ("many forms") allows a base class handle to point to a derived class object.
When a method is declared as `virtual`, SystemVerilog looks at the **object type**, not the handle type, to decide which method to call.

```mermaid
graph TD
    H[Base Class Handle] -->|Points to| O(Derived Class Object)
    O --> M1(Non-virtual Method: Base Class Version Called)
    O --> M2(Virtual Method: Derived Class Version Called)
```

**Rule of Thumb:**
- Always make class methods `virtual` in SV/UVM testbenches unless you have a specific reason not to. It enables true polymorphism.

```systemverilog
class Base;
  virtual function void display();
    $display("Base");
  endfunction
endclass

class Derived extends Base;
  function void display();
    $display("Derived");
  endfunction
endclass

Base b;
Derived d;

initial begin
  d = new();
  b = d;       // Base handle points to derived object
  b.display(); // Prints "Derived" because display() is virtual
end
```
