# Copying and Cloning in SystemVerilog

When working with objects, especially in UVM transactions, copying and cloning are essential concepts. Since SystemVerilog uses handles (pointers) for objects, simple assignment doesn't copy the object, it only copies the handle.

```mermaid
graph LR
    subgraph "Assignment (Handle Copy)"
    A(Handle A) --> Obj1[Object 1]
    B(Handle B) --> Obj1
    end

    subgraph "Shallow Copy"
    C(Handle C) --> Obj2[Object 2: {data: 1, ptr: Ptr1}]
    D(Handle D) --> Obj3[Object 3: {data: 1, ptr: Ptr1}]
    end

    subgraph "Deep Copy"
    E(Handle E) --> Obj4[Object 4: {data: 1, ptr: Ptr2}]
    F(Handle F) --> Obj5[Object 5: {data: 1, ptr: Ptr3}]
    end
```

## 1. Assignment (Handle Copy)

Assigning one handle to another does **not** create a new object. It makes both handles point to the exact same object in memory.

```systemverilog
class Packet;
  int id;
endclass

Packet p1, p2;

initial begin
  p1 = new();
  p1.id = 10;

  // Handle copy: p2 points to the SAME object as p1
  p2 = p1;

  p2.id = 20; // This modifies the object p1 is pointing to!
  $display(p1.id); // Prints 20
end
```

## 2. Shallow Copy

SystemVerilog provides a built-in shallow copy operator (`new`). It creates a **new object** and copies all class properties (variables) from the original object to the new object.

**WARNING:** If the original object contains handles to *other* objects, shallow copy only copies the *handles*, not the objects they point to. The new object will share sub-objects with the original object.

```systemverilog
class Header;
  int type_id;
endclass

class Packet;
  int id;
  Header hdr; // Object handle inside Packet

  function new();
    hdr = new();
  endfunction
endclass

Packet p1, p2;

initial begin
  p1 = new();
  p1.id = 10;
  p1.hdr.type_id = 5;

  // Shallow copy: p2 points to a NEW object
  p2 = new p1;

  p2.id = 20; // Only changes p2's id

  // WARNING: p1 and p2 SHARE the 'hdr' object!
  p2.hdr.type_id = 99;
  $display(p1.hdr.type_id); // Prints 99
end
```

## 3. Deep Copy

Deep copy creates a complete, independent copy of an object *and all its sub-objects*. SystemVerilog doesn't have a built-in deep copy operator, so you must implement a custom `copy()` method in your classes.

In UVM, this is done by overriding the `do_copy()` method or using UVM field macros.

```systemverilog
class Header;
  int type_id;

  function void copy(Header rhs);
    this.type_id = rhs.type_id;
  endfunction
endclass

class Packet;
  int id;
  Header hdr;

  function new();
    hdr = new();
  endfunction

  // Deep copy implementation
  function void copy(Packet rhs);
    this.id = rhs.id;
    this.hdr.copy(rhs.hdr); // Call sub-object's copy method
  endfunction
endclass

Packet p1, p2;

initial begin
  p1 = new();
  p1.id = 10;
  p1.hdr.type_id = 5;

  p2 = new();
  p2.copy(p1); // Deep copy

  p2.id = 20;
  p2.hdr.type_id = 99; // p1's hdr is unaffected!
  $display(p1.hdr.type_id); // Prints 5
end
```

## 4. The `clone()` Pattern

A `clone()` method creates a new object and deep-copies the current object's data into it, returning a handle to the new object. It's extremely common in UVM (e.g., `uvm_object::clone()`).

```systemverilog
class Packet;
  // ... (properties and copy method as above) ...

  // Factory/clone pattern
  function Packet clone();
    Packet c = new();
    c.copy(this); // Assuming copy() does deep copy
    return c;
  endfunction
endclass
```
