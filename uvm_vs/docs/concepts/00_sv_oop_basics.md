# SystemVerilog Object-Oriented Programming (OOP) Basics

## Core Concepts

SystemVerilog adds OOP features to Verilog, making it easier to build reusable and scalable testbenches.

1.  **Classes:** Blueprints for creating objects. They encapsulate data (properties) and behavior (methods/tasks/functions).
2.  **Objects:** Instances of classes allocated in memory.
3.  **Inheritance:** Creating new classes based on existing ones to reuse code and add features.
4.  **Polymorphism:** The ability of different objects to respond to the same method call in their own way, typically through virtual methods.

## Class Hierarchy & Inheritance

```mermaid
classDiagram
    class BaseTransaction {
        +bit [31:0] addr
        +bit [31:0] data
        +print() void
    }
    class ReadTransaction {
        +bit is_read = 1
        +print() void
    }
    class WriteTransaction {
        +bit is_read = 0
        +print() void
    }
    BaseTransaction <|-- ReadTransaction
    BaseTransaction <|-- WriteTransaction
```

## Polymorphism Example

```systemverilog
class Base;
  virtual function void display();
    $display("I am Base");
  endfunction
endclass

class Derived extends Base;
  function void display();
    $display("I am Derived");
  endfunction
endclass

// Usage
Base b;
Derived d = new();
b = d; // Base handle pointing to Derived object
b.display(); // Calls Derived's display() because of 'virtual'
```
