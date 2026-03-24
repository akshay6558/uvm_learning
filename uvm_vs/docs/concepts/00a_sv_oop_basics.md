# SystemVerilog OOP Basics

Object-Oriented Programming (OOP) is a fundamental concept in SystemVerilog, heavily used in methodologies like UVM. OOP allows us to create reusable, modular, and scalable testbenches.

## Core Concepts

### 1. Classes and Objects

- **Class:** A blueprint or template. It defines the variables (properties) and methods (tasks/functions) that its objects will have.
- **Object:** An instance of a class. Memory is allocated when the object is created using the `new()` constructor.
- **Handle:** A pointer or reference to an object. When you declare a variable of a class type, you are declaring a handle.

```systemverilog
class Transaction;
  // Properties (Data)
  rand bit [31:0] addr;
  rand bit [31:0] data;
  bit             write_en;

  // Methods (Behavior)
  function void print();
    $display("Addr: %0h, Data: %0h, Write: %0b", addr, data, write_en);
  endfunction
endclass

// Usage
Transaction t1;      // t1 is a handle, currently null
t1 = new();          // Object created, t1 now points to it
```

### 2. Inheritance

Inheritance allows you to create a new class (derived or child class) based on an existing class (base or parent class). The derived class inherits all properties and methods of the base class and can add new ones or modify existing ones.

- Use the `extends` keyword.
- Call the parent's constructor using `super.new()`.

```systemverilog
class ErrorTransaction extends Transaction;
  // New property
  rand bit error_inject;

  // Constructor
  function new();
    super.new(); // Call parent constructor
  endfunction
endclass
```

### 3. Polymorphism

Polymorphism ("many forms") allows a base class handle to point to an object of a derived class. When a method is called via the base handle, the actual method executed depends on the object type being pointed to, provided the method is declared as `virtual`.

- **Virtual Methods:** Methods in the base class that can be overridden by derived classes.
- Essential for UVM components (e.g., a generic `driver` calling a generic `seq_item`'s `print()` method, which actually calls the specific `axi_seq_item`'s `print()` method).

```systemverilog
class Base;
  virtual function void display();
    $display("I am Base");
  endfunction
endclass

class Derived extends Base;
  function void display(); // Overriding parent method
    $display("I am Derived");
  endfunction
endclass

// Usage
Base b_handle;
Derived d_obj = new();

b_handle = d_obj; // Base handle points to Derived object
b_handle.display(); // Calls Derived's display() because it's virtual!
```

## Visualization: Inheritance & Polymorphism

```mermaid
classDiagram
    class Transaction {
        +bit[31:0] addr
        +bit[31:0] data
        +print() virtual
    }
    class ReadTransaction {
        +bit[1:0] read_burst_type
        +print()
    }
    class WriteTransaction {
        +bit[3:0] write_strobe
        +print()
    }

    Transaction <|-- ReadTransaction
    Transaction <|-- WriteTransaction
```

When a generic components holds a `Transaction` handle, it can point to either a `ReadTransaction` or a `WriteTransaction`. Calling `print()` will automatically route to the correct implementation.
