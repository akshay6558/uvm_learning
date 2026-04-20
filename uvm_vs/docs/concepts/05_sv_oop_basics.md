# Concept 5: SystemVerilog OOP Basics

## What is OOP in SystemVerilog?

Object-Oriented Programming (OOP) in SystemVerilog allows for creating reusable, modular testbench components. The fundamental building blocks are **classes** and **objects**.

### Key Concepts

1.  **Class:** A blueprint defining properties (variables) and methods (tasks/functions).
2.  **Object:** An instance of a class, created using the `new()` constructor.
3.  **Encapsulation:** Hiding internal details using `local` or `protected` keywords.
4.  **Inheritance:** Creating new classes (derived) based on existing ones (base) using the `extends` keyword.
5.  **Polymorphism:** Using base class handles to refer to derived class objects, enabling dynamic method dispatch via `virtual` methods.

## Visualizing OOP Relationships

```mermaid
classDiagram
    class uvm_object {
        +string name
        +new(string name)
        +print()
    }

    class axi_transaction {
        +bit[31:0] addr
        +bit[31:0] data
        +bit write_en
        +new(string name)
        +randomize()
    }

    class axi_burst_transaction {
        +int burst_len
        +new(string name)
        +virtual calculate_size()
    }

    uvm_object <|-- axi_transaction : extends
    axi_transaction <|-- axi_burst_transaction : extends
```

## Abstract Classes and Virtual Methods

*   **Abstract Class (`virtual class`):** Cannot be instantiated directly. Serves as a template for subclasses.
*   **Pure Virtual Method (`pure virtual task/function`):** A method declared in an abstract class without implementation. Subclasses *must* implement it.
*   **Virtual Method:** Enables polymorphism. When called via a base class handle pointing to a derived object, the derived class's implementation is executed.

## Memory Management

SystemVerilog has automatic garbage collection. An object is destroyed when there are no more active handles pointing to it.

```systemverilog
// Example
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
Base b;
Derived d;

initial begin
  d = new();
  b = d;       // Base handle points to derived object
  b.display(); // Calls Derived::display() because display() is virtual
end
```
