# Concept 0: SystemVerilog OOP Basics

## What is OOP in SystemVerilog?

Object-Oriented Programming (OOP) allows us to create modular, reusable, and scalable verification environments. In UVM, everything is an object!

### Key Concepts

1.  **Class & Object**: A `class` is a blueprint. An `object` is a specific instance of that blueprint created in memory using `new()`.
2.  **Inheritance**: A derived class inherits properties and methods from a base class using the `extends` keyword.
3.  **Polymorphism**: The ability of a base class handle to refer to a derived class object, and call the derived class's overridden methods (using `virtual` functions/tasks).

### Visualizing Inheritance & Polymorphism

```mermaid
classDiagram
    class packet {
        +bit [31:0] addr
        +bit [31:0] data
        +new()
        +display()*
    }

    class error_packet {
        +bit error_flag
        +display()
    }

    packet <|-- error_packet : Inheritance
```

*When `display()` is declared as `virtual` in `packet`, calling `p.display()` when `p` points to an `error_packet` will execute `error_packet`'s display method. This is Polymorphism.*

## Handles vs Objects

In SystemVerilog:
- `packet p;` creates a **handle** (like a pointer). It is initially `null`.
- `p = new();` creates an **object** in memory and assigns its address to the handle `p`.

## The `this` Keyword

Used to refer to the current class instance, resolving ambiguity between class properties and local variables in a method.

```systemverilog
function new(bit [31:0] addr);
  this.addr = addr; // this.addr is the class property, addr is the argument
endfunction
```