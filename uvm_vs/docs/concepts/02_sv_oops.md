# Concept 2: SystemVerilog OOP Basics

## What is OOP in SystemVerilog?

Object-Oriented Programming (OOP) revolves around modeling real-world entities or concepts as "objects" that contain both data (properties) and methods (functions/tasks) that operate on that data. This encapsulates data and logic, promoting modularity and reusability.

### 1. Classes vs Objects

- **Class**: A blueprint or template for creating objects. It defines the structure (variables) and behavior (tasks/functions).
- **Object**: An instance of a class, created in memory based on the class blueprint.

```systemverilog
class my_packet;
  // Properties (variables)
  rand bit [7:0] data;
  rand bit [3:0] address;

  // Methods (functions/tasks)
  function void print();
    $display("Address: %h, Data: %h", address, data);
  endfunction
endclass

// Object creation
my_packet pkt1;
pkt1 = new(); // 'new' constructs the object in memory
```

### 2. Inheritance

Inheritance allows a new class (subclass/child) to acquire properties and methods from an existing class (superclass/parent). This fosters code reuse and establishes a hierarchical relationship.

```systemverilog
class my_packet_ext extends my_packet;
  // New property
  rand bit [3:0] id;

  // Overriding a method (Polymorphism concept)
  function void print();
    super.print(); // Call parent's print method
    $display("ID: %h", id);
  endfunction
endclass
```

### 3. Polymorphism

Polymorphism ("many forms") allows objects of different classes related by inheritance to be treated as objects of a common superclass. The correct method implementation (from the child class) is executed dynamically at runtime if the method is declared `virtual`.

```mermaid
graph TD;
    Animal-->Dog;
    Animal-->Cat;
    Animal(speak)
    Dog(speak: woof)
    Cat(speak: meow)
```

```systemverilog
class animal;
  virtual function void speak();
    $display("Generic animal sound");
  endfunction
endclass

class dog extends animal;
  function void speak();
    $display("Woof!");
  endfunction
endclass

animal a;
dog d = new();
a = d;
a.speak(); // Output: "Woof!" because `speak` is virtual
```

### 4. Copy vs. Clone

A common point of confusion in UVM and SystemVerilog:

- **Copy**: Transferring the *values* of properties from one existing object to another existing object.
- **Clone**: Creating a completely *new* object that is an exact replica of an existing object (essentially: `new` + `copy`).

#### Shallow Copy
Copies only top-level properties. If the object contains handles to other objects, only the handles are copied, not the underlying objects.

```systemverilog
class A; int x; endclass
class B; A obj_a = new(); int y; endclass

B b1 = new(); b1.y = 10; b1.obj_a.x = 20;
B b2 = new b1; // Shallow copy
```

#### Deep Copy (What UVM typically aims for via `do_copy` or `copy`)
Copies all properties recursively, creating new instances for any nested object handles so they are entirely independent.

```mermaid
graph LR;
    subgraph Original Object
        O[b1] -->|handle| A_orig[A instance (x=20)]
        O -->|value| Y_orig[y=10]
    end

    subgraph Deep Copy Object
        C[b2] -->|new handle| A_copy[NEW A instance (x=20)]
        C -->|copied value| Y_copy[y=10]
    end
```

## Check Your Understanding

- Can you assign a child class handle to a parent class variable?
- Why is `virtual` important for methods intended to be overridden?
- What happens if you perform a shallow copy of an object containing a nested queue of objects?
