# 00a. SystemVerilog Object-Oriented Programming (OOP)

SystemVerilog extends Verilog by adding full Object-Oriented Programming (OOP) capabilities. This is the foundation of UVM.

## Key Concepts

### 1. Classes and Objects
A **class** is a blueprint. An **object** is an instance of that class. A **handle** is a pointer to the object.

```mermaid
graph LR
    A[Class Definition] -->|Constructs| B(Object Instance in Memory)
    C[Handle Variable] -->|Points to| B
```

### 2. Inheritance
Inheritance allows a new class (derived class) to inherit properties and methods from an existing class (base class).

```mermaid
classDiagram
    class Transaction {
        +int address
        +int data
        +print()
    }
    class ReadTransaction {
        +int read_delay
        +print()
    }
    Transaction <|-- ReadTransaction : Inherits
```

### 3. Polymorphism
Polymorphism ("many forms") allows a base class handle to point to a derived class object, and if a method is `virtual`, the derived class's implementation will be called.

```systemverilog
class Base;
  virtual function void print();
    $display("Base");
  endfunction
endclass

class Derived extends Base;
  function void print();
    $display("Derived");
  endfunction
endclass

// Usage
Base b;
Derived d = new();
b = d; // Base handle points to Derived object
b.print(); // Output: "Derived" (because print is virtual)
```
