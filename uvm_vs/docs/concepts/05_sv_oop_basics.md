# Concept 2: SystemVerilog Object-Oriented Programming (OOP) Basics

## 📘 Why OOP in SystemVerilog?

Hardware languages like Verilog focus on structural blocks and static instantiation. But verification environments need flexibility: dynamic memory allocation, easy reconfiguration, and code reuse. This is where OOP comes in.

UVM is entirely built on SystemVerilog's OOP features. If you understand SV OOP, you will understand UVM.

## 🧱 The Core Concepts

### 1. Classes and Objects

- **Class:** A blueprint defining properties (variables) and methods (functions/tasks).
- **Object:** An instance of a class. When you `create()` or `new()` a class, you get an object.
- **Handle:** A pointer to an object. When you declare `my_class c1;`, `c1` is just a handle. Until you call `c1 = new();`, `c1` points to `null`.

### 2. Inheritance

Inheritance allows a new class to absorb the properties and methods of an existing class.
- The original class is the **Base Class** (or Superclass).
- The new class is the **Derived Class** (or Subclass).

```mermaid
classDiagram
    class Animal {
      +int age
      +eat()
    }
    class Dog {
      +bark()
    }
    Animal <|-- Dog : Inherits
```

In UVM, you constantly inherit from base classes (e.g., `class my_driver extends uvm_driver;`).

### 3. Polymorphism & Virtual Methods

**Polymorphism** means "many forms." It allows a base class handle to point to a derived class object.

**Virtual Methods** are crucial for polymorphism. If a method in a base class is declared `virtual`, the simulator looks at the *actual object type* (not the handle type) to decide which method implementation to execute.

Without `virtual`: The method of the *handle type* is called.
With `virtual`: The method of the *object type* is called.

```mermaid
flowchart TD
    A[Base Handle 'b'] --> B{Points to?}
    B -->|Base Object| C[Execute Base Method]
    B -->|Derived Object| D{Method is Virtual?}
    D -->|Yes| E[Execute Derived Method]
    D -->|No| F[Execute Base Method]
```

### 4. `super` Keyword

When a derived class overrides a method of its base class, it can still call the base class's version using `super.method_name()`. This is very common in UVM phases (e.g., `super.build_phase(phase);`).

### 5. Parameterized Classes

You can pass data types as parameters to a class. This makes the class highly reusable.
```systemverilog
class mailbox #(type T = int);
  T data;
endclass
```
UVM uses this heavily (e.g., `uvm_driver #(axi_seq_item)`).

## 📝 Key Takeaways for UVM

1. **Everything is an Object:** Sequences, Drivers, Monitors—they are all class objects created dynamically.
2. **Handles vs Objects:** `null` pointer exceptions happen when you forget to instantiate an object using `create()` or `new()`.
3. **Virtual Methods are Mandatory for Overriding:** Standard UVM functions like `build_phase`, `run_phase`, and `body` are all virtual methods. When you extend a UVM class, you are overriding these virtual methods.
