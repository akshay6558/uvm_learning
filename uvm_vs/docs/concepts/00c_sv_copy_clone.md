# Shallow vs. Deep Copy and `clone()`

When duplicating objects in SystemVerilog, you must understand the difference between copying handles, shallow copies, and deep copies.

## Memory Visualization

```mermaid
graph TD
    A[Handle 1] --> B(Object A Memory)
    C[Handle 2] -.->|Assignment `h2 = h1`| B

    D[Handle 3] -.->|Shallow Copy `new h1`| E(Object B Memory)
    B --Nested Object Handle--> F(Nested Object Memory)
    E --Nested Object Handle Copied--> F

    G[Handle 4] -.->|Deep Copy / Clone| H(Object C Memory)
    H --New Nested Object Handle--> I(New Nested Object Memory)
    F -.->|Values Copied| I
```

## 1. Handle Assignment
Simply assigning one handle to another does **not** create a new object. Both handles point to the exact same memory location.

```systemverilog
Packet p1 = new();
Packet p2 = p1; // Both p1 and p2 point to the same object!
```

## 2. Shallow Copy
A shallow copy creates a new object and copies all properties. However, if the object contains handles to *other* objects, only the handles are copied, not the underlying nested objects.

```systemverilog
Packet p1 = new();
Packet p2 = new p1; // Shallow copy
```

## 3. Deep Copy
A deep copy creates a new object, copies properties, AND recursively creates new objects for any nested handles. SystemVerilog does not have a built-in deep copy; you must implement it yourself.

```systemverilog
class Header;
  int id;
endclass

class Packet;
  Header hdr;

  function new();
    hdr = new();
  endfunction

  // Custom Deep Copy method
  function void copy(Packet rhs);
    this.hdr.id = rhs.hdr.id; // Copy nested object values
  endfunction
endclass
```

## 4. The `clone()` Concept
In UVM, you often need to create an exact duplicate of an object without knowing its specific derived type (due to polymorphism). The `clone()` pattern combines creation (`new`) and deep copying.

```systemverilog
virtual function Packet clone();
  Packet c = new();
  c.copy(this); // Assuming a deep copy function exists
  return c;
endfunction
```
