# Concept 02: SystemVerilog OOP Basics

Object-Oriented Programming (OOP) in SystemVerilog allows for creating reusable, modular, and scalable verification environments. In UVM, almost everything is an object (Transactions, Components, Tests).

## 1. Classes and Objects
A `class` is a blueprint. An `object` is an instance of that class in memory.
- **Properties:** Variables declared inside a class.
- **Methods:** Tasks and functions declared inside a class.

```systemverilog
class packet;
  // Properties
  rand bit [31:0] addr;
  rand bit [31:0] data;

  // Method
  function void print();
    $display("Addr: %0h, Data: %0h", addr, data);
  endfunction
endclass

// Instantiation
packet pkt;           // Handle declaration
pkt = new();          // Object creation (memory allocation)
```

## 2. Inheritance
Inheritance allows a new class (`child`) to acquire the properties and methods of an existing class (`parent`), promoting code reuse.

```systemverilog
class error_packet extends packet;
  bit error_flag;

  // Overriding parent method
  function void print();
    super.print(); // Call parent's print()
    $display("Error: %0b", error_flag);
  endfunction
endclass
```

## 3. Polymorphism
Polymorphism ("many forms") allows a parent class handle to point to a child class object. The `virtual` keyword is essential here. It ensures that when a method is called via a parent handle, the child's overridden method is executed instead.

```systemverilog
class base;
  virtual function void display();
    $display("Base");
  endfunction
endclass

class child extends base;
  function void display();
    $display("Child");
  endfunction
endclass

base b_h;
child c_h = new();

initial begin
  b_h = c_h;      // Parent handle points to child object
  b_h.display();  // Prints "Child" because of 'virtual' keyword
end
```

## 4. Encapsulation
Protecting data from unintended modifications using access modifiers:
- `local`: Accessible only within the same class.
- `protected`: Accessible within the class and its children (extended classes).
- `public` (Default): Accessible from anywhere.
