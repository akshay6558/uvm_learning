# Concept 2: SystemVerilog OOP Basics

## What is OOP in SystemVerilog?

Object-Oriented Programming (OOP) is a paradigm that organizes code around objects rather than functions. In SystemVerilog, classes form the basis of OOP and are critical for constructing advanced testbenches, particularly in UVM.

## Key Concepts:

### 1. Classes and Handles
- **Class:** A blueprint that defines properties (variables) and methods (functions/tasks).
- **Handle:** A reference (similar to a pointer) that points to an object in memory.

### 2. Inheritance
- Inheritance allows you to create a new class (derived) from an existing class (base).
- The derived class inherits all properties and methods of the base class.
- The `super` keyword refers to the base class, commonly used in constructors (`super.new()`).

### 3. Polymorphism
- Polymorphism ("many forms") allows methods to do different things based on the object's class.
- Requires:
  1. Base class handle pointing to a derived class object.
  2. Method must be declared `virtual`.
- Crucial in UVM because UVM base components handle derived components dynamically without knowing their exact type.

### 4. Copy vs. Clone

#### Shallow Copy
- A shallow copy copies only the top-level properties.
- If a class contains an inner object, the copy will point to the *same inner object instance* (they share it).

#### Deep Copy
- A deep copy creates new instances for all inner objects, ensuring the copy is completely independent of the original.

#### The Clone Pattern
- A standard pattern (used heavily in UVM) that creates a new object and then deep copies the current object into it.
- **Clone = Create + Deep Copy**

## Visualizations

### The Cloning Process

```mermaid
graph LR
    A[Original Object] -->|Deep Copy| C(New Object)
    B[Clone Call] --> C
    A --> D{Inner Obj 1}
    C --> E{New Inner Obj 1}
    style A fill:#f9f,stroke:#333,stroke-width:2px
    style C fill:#bbf,stroke:#333,stroke-width:2px
```

## Summary
Understanding classes, handles, inheritance, polymorphism, and copying/cloning mechanisms is fundamental before diving into UVM architectures.
