# Concept: SystemVerilog OOP Basics

## Why OOP in Verification?
Object-Oriented Programming (OOP) allows us to create modular, reusable, and scalable testbenches. UVM is entirely built on SystemVerilog OOP.

## 1. Classes and Objects
- **Class:** A blueprint containing variables (properties) and tasks/functions (methods).
- **Object:** An instance of a class, created in memory using the `new()` constructor.
- **Handle:** A pointer to an object.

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

## 2. Inheritance
Allows a new class (child/derived) to inherit properties and methods from an existing class (parent/base). Use the `extends` keyword.

```systemverilog
class ReadTransaction extends Transaction;
  bit read_enable;

  // Overriding the print method
  function void print();
    super.print(); // Call parent method
    $display("Read Enable: %0b", read_enable);
  endfunction
endclass
```

## 3. Polymorphism and Virtual Methods
Polymorphism allows a parent class handle to point to a child class object.
If a method is declared as `virtual`, the system will look at the *object type* (child) rather than the *handle type* (parent) to decide which method to execute.

**Rule of Thumb:** ALWAYS declare class methods as `virtual` in base classes if you expect them to be overridden!

## 4. Copy vs Clone

### Shallow Copy
Copies only the first-level properties. If a class contains a handle to another object, only the handle is copied (both point to the same nested object).
`tr2 = new tr1;`

### Deep Copy
Copies all levels. You must implement a custom `copy()` method to allocate new objects for nested handles.

### Clone
A two-step process heavily used in UVM:
1. Create a new object of the same type.
2. Deep copy the properties from the original object to the new one.

```systemverilog
// UVM-style Clone implementation pattern
virtual function Transaction clone();
  Transaction c = new();
  c.copy(this);
  return c;
endfunction
```
