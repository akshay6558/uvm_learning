# Concept 00: SystemVerilog OOP Basics

Object-Oriented Programming (OOP) in SystemVerilog allows for creating reusable and modular verification environments.

## 🏗️ Classes vs. Objects vs. Handles

- **Class:** A blueprint or template. It defines the properties (variables) and methods (functions/tasks).
- **Object:** An instance of a class allocated in memory.
- **Handle:** A pointer to the object. It's the variable you use to interact with the object.

### 🧠 Memory Map Visualization (Handles vs Objects)

```mermaid
graph LR
    subgraph Handles
        h1[Packet p1]
        h2[Packet p2]
    end

    subgraph Memory (Objects)
        obj1[Object A <br/> id=1, data=8'hFF]
        obj2[Object B <br/> id=2, data=8'h00]
    end

    h1 -->|Points to| obj1
    h2 -->|Points to| obj1

    style h1 fill:#f9f,stroke:#333,stroke-width:2px
    style h2 fill:#f9f,stroke:#333,stroke-width:2px
    style obj1 fill:#bbf,stroke:#333,stroke-width:2px
    style obj2 fill:#ddd,stroke:#333,stroke-width:2px
```
*Notice how both handles `p1` and `p2` can point to the same object!*

## 🛠️ Constructors: `new()`

In SystemVerilog, objects must be explicitly created using the `new()` function.

```systemverilog
class Packet;
  int id;
  function new(int _id = 0);
    id = _id;
  endfunction
endclass

// Usage
Packet p;       // Handle is null
p = new(5);     // Object created, p points to it
```

## 🧬 Inheritance

Inheritance allows a new class (derived class) to inherit properties and methods from an existing class (base class).

```systemverilog
class BasePacket;
  int addr;
endclass

class BadPacket extends BasePacket;
  int error_code; // Has both addr and error_code
endclass
```

## 🎭 Polymorphism

Polymorphism allows a base class handle to hold an object of a derived class, and call overridden methods correctly (using the `virtual` keyword).

```systemverilog
class Animal;
  virtual function void speak();
    $display("Animal sound");
  endfunction
endclass

class Dog extends Animal;
  virtual function void speak();
    $display("Woof!");
  endfunction
endclass

Animal a;
Dog d = new();
a = d; // Base handle points to derived object
a.speak(); // Prints "Woof!" due to polymorphism
```
