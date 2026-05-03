# Concept 00a: Object-Oriented Programming (OOP) in SystemVerilog

Understanding OOP is the key to mastering UVM. UVM testbenches are built using classes that instantiate other classes, pass handles around, and override behaviors.

## Core OOP Concepts

1. **Class vs Object**: A `class` is a blueprint (like a module definition). An `object` is an instance of a class (created using the `new()` function).
2. **Handles**: SystemVerilog uses handles (pointers) to refer to objects. If you assign one handle to another, they both point to the *same* object in memory.
3. **Inheritance**: Creating a new class (`extends`) based on an existing one, inheriting its properties and methods.
4. **Polymorphism**: The ability to treat an object of a derived class as an object of its base class. Combined with `virtual` methods, this allows calling the overridden function of the derived class even through a base class handle.

## Visualizing Inheritance and Polymorphism

```mermaid
classDiagram
    class Transaction {
        +bit [31:0] addr
        +bit [31:0] data
        +display() void
    }
    class WriteTransaction {
        +bit write_en
        +display() void
    }
    Transaction <|-- WriteTransaction : extends
```

### Why Virtual Functions?

Without `virtual`, if you point a `Transaction` handle to a `WriteTransaction` object and call `display()`, it calls `Transaction::display()`.
With `virtual`, it dynamically looks up the object type at runtime and calls `WriteTransaction::display()`. This is how UVM factory overrides work!
