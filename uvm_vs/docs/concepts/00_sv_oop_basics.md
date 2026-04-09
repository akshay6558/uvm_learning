# SystemVerilog OOP Basics

Object-Oriented Programming (OOP) in SystemVerilog allows for the creation of reusable, scalable, and modular testbenches.

## Core Concepts

1.  **Class:** A blueprint or template. It defines properties (variables) and methods (functions/tasks).
2.  **Object:** An instance of a class. Created using the `new()` constructor.
3.  **Handle:** A pointer to an object. In SV, you don't manipulate objects directly; you use handles.
4.  **Inheritance:** Creating a new class (subclass/child) that inherits properties and methods from an existing class (superclass/parent) using the `extends` keyword.
5.  **Polymorphism:** The ability of a handle of a base class type to point to an object of an extended class type, and to call the extended class's methods if they are declared `virtual`.

## Visualizing OOP Flow

```mermaid
classDiagram
    class BasePacket {
        +int addr
        +int data
        +new()
        +virtual void display()
    }
    class ErrorPacket {
        +bit error_flag
        +new()
        +virtual void display()
    }
    BasePacket <|-- ErrorPacket : Inheritance

    note for BasePacket "Base Class (Parent)"
    note for ErrorPacket "Extended Class (Child)"
```

## Creating Objects and Using Handles

```mermaid
flowchart LR
    A[Declare Handle:\n BasePacket pkt;] -->|Handle is null| B(null)
    A -->|Call Constructor:\n pkt = new();| C[Memory Allocated\nfor Object]
    C --> D{Use Object:\n pkt.addr = 10;\n pkt.display();}
```

## Polymorphism and Virtual Methods

Polymorphism allows you to write generic code. If `display()` is a `virtual` method in the base class, and you have a base class handle pointing to a child class object, calling `display()` will execute the child's implementation.

```systemverilog
BasePacket bp;
ErrorPacket ep;

ep = new();
bp = ep; // Valid: Base handle can point to child object

bp.display(); // Calls ErrorPacket's display() because it's virtual!
```
