# SystemVerilog Object-Oriented Programming (OOP) Fundamentals

## Core Concepts

SystemVerilog extends Verilog with powerful OOP features, essential for building reusable and scalable UVM testbenches.

### 1. Classes and Objects

A **class** is a blueprint (like a struct with functions). An **object** is an instance of that class residing in memory. A **handle** is a pointer to that object.

```mermaid
graph LR
    A[Class Blueprint: axi_transaction] -->|Instantiation `new()`| B((Object Instance in Memory))
    C[Handle: `tx`] -.->|Points to| B
```

### 2. Inheritance

Inheritance allows a child class to inherit properties and methods from a parent class.

```mermaid
classDiagram
    class uvm_transaction {
        +int transaction_id
        +print()
    }
    class axi_transaction {
        +int addr
        +int data
        +int write_enable
        +print()
    }
    uvm_transaction <|-- axi_transaction : Inherits
```

### 3. Polymorphism

Polymorphism ("many forms") allows a base class handle to point to a derived class object. This is the cornerstone of UVM's factory pattern.

*   **Virtual Methods:** By declaring a method `virtual` in the base class, SystemVerilog resolves the method call at runtime based on the *actual object type*, not the handle type.

```systemverilog
class Base;
  virtual function void display();
    $display("I am Base");
  endfunction
endclass

class Derived extends Base;
  virtual function void display();
    $display("I am Derived");
  endfunction
endclass

// Polymorphism in action:
Base b;
Derived d = new();
b = d; // Base handle points to Derived object
b.display(); // Prints "I am Derived" because of `virtual`
```

### 4. Encapsulation

Encapsulation hides the internal state of an object and requires all interaction to be performed through an object's methods.

*   `local`: Accessible only within the class where it is declared.
*   `protected`: Accessible within the class and its derived classes.
*   `public` (default): Accessible from anywhere.
