# Concept 05: SystemVerilog Object-Oriented Programming (OOP)

## Introduction
Object-Oriented Programming (OOP) in SystemVerilog helps build modular, reusable, and scalable testbenches. Before UVM, understanding these SV fundamentals is strictly required.

## Classes and Objects
A `class` is a blueprint. An `object` is an instance of a class, allocated dynamically using the `new()` constructor.

```systemverilog
class Packet;
  bit [31:0] data;
  function new();
    data = 32'hDEADBEEF;
  endfunction
endclass
```

## Inheritance and Polymorphism
Inheritance allows a child class to inherit properties and methods from a parent class using the `extends` keyword. Polymorphism allows calling the appropriate derived method through a base class handle, provided the method is declared as `virtual`.

## Copy vs. Clone

Understanding how to duplicate objects is critical in testbenches (e.g., saving expected transactions in a scoreboard).

*   **Shallow Copy (`new` with argument):** Copies the top-level properties. If the object contains handles to other objects, only the handles are copied, not the underlying objects themselves.
*   **Deep Copy (Custom `copy` method):** Recursively copies all nested objects to ensure total independence.
*   **Clone:** A design pattern where an object creates a full, independent copy of itself and returns a handle. Typically, `clone()` creates a `new()` object and then calls `copy()`.

```mermaid
graph TD
    A[Original Object] --> B(Handle 1)
    A --> C(Handle 2)

    subgraph Shallow Copy
    A_copy[Copied Object] --> B
    A_copy --> C
    end

    subgraph Deep Copy
    A_deep[Copied Object] --> B_new(New Handle 1)
    A_deep --> C_new(New Handle 2)
    end
```
