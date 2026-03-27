# Concept 3: Shallow vs Deep Copy & Clone

Copying objects in SystemVerilog requires careful attention. Let's look at the differences between shallow and deep copying.

## 1. Shallow Copy (The `new` Copy)

A shallow copy duplicates the primary object's properties (like integers and strings) into a new object. However, if the object contains a handle pointing to a **sub-object**, only the handle is copied—not the sub-object itself.

```systemverilog
class Address;
  int id = 5;
endclass

class Packet;
  int data = 10;
  Address addr_h;
  function new();
    addr_h = new();
  endfunction
endclass

Packet p1, p2;

initial begin
  p1 = new();
  p2 = new p1; // Shallow copy

  // Changing p2's simple data doesn't affect p1
  p2.data = 20;
  $display(p1.data); // Prints 10

  // Changing p2's sub-object DOES affect p1!
  p2.addr_h.id = 99;
  $display(p1.addr_h.id); // Prints 99! They share the same Address object.
end
```

### Visualizing Shallow Copy

```mermaid
graph TD
    A[Handle `p1`] --> B(Packet Object 1)
    C[Handle `p2`] --> D(Packet Object 2)
    B --> E{data: 10}
    D --> F{data: 20}
    B --> G[Handle `addr_h`]
    D --> H[Handle `addr_h`]
    G -.-> I((Address Object: id 99))
    H -.-> I
```

Notice how both packets point to the exact same `Address` object! This is dangerous for UVM transactions!

## 2. Deep Copy

A deep copy duplicates the main object AND all of its sub-objects, creating a completely independent copy. SystemVerilog doesn't have a built-in deep copy; you must write a custom `copy()` method.

```systemverilog
class Packet;
  int data = 10;
  Address addr_h;

  function new();
    addr_h = new();
  endfunction

  // Custom deep copy method
  function void copy(Packet src);
    this.data = src.data;           // Copy simple properties
    this.addr_h = new src.addr_h;   // Shallow copy the sub-object (Creates new one!)
  endfunction
endclass

Packet p1, p2;

initial begin
  p1 = new();
  p2 = new();
  p2.copy(p1); // Deep copy!

  p2.addr_h.id = 99;
  $display(p1.addr_h.id); // Prints 5! They are completely independent.
end
```

### Visualizing Deep Copy

```mermaid
graph TD
    A[Handle `p1`] --> B(Packet Object 1)
    C[Handle `p2`] --> D(Packet Object 2)
    B --> G[Handle `addr_h`]
    D --> H[Handle `addr_h`]
    G -.-> I((Address Object 1: id 5))
    H -.-> J((Address Object 2: id 99))
```

## 3. The `clone()` Method

In UVM, you frequently need to copy an object when you only have a base-class handle to it (Polymorphism!). A `copy()` method requires you to have an existing object of the correct type. A `clone()` method creates the new object AND copies the data, returning a base-class handle.

```systemverilog
class Base;
  virtual function Base clone();
    Base b;
    b = new();
    b.copy(this);
    return b;
  endfunction
endclass

class Child extends Base;
  int data;

  virtual function void copy(Child src);
    this.data = src.data;
  endfunction

  virtual function Base clone();
    Child c;
    c = new();
    c.copy(this);
    return c;
  endfunction
endclass
```

With `clone()`, UVM sequencers can safely duplicate transactions without needing to know exactly what type of transaction it is!
