# SystemVerilog Copying and Cloning

When working with class objects in SystemVerilog, simply assigning one object handle to another does not duplicate the object. Both handles point to the exact same object in memory. To create a duplicate, we need copying.

## Assignment vs Copy

```systemverilog
class Packet;
  int id;
endclass

Packet p1, p2;
p1 = new();
p1.id = 1;

// THIS IS JUST A REFERENCE ASSIGNMENT!
p2 = p1;
p2.id = 5; // Modifies the single object. p1.id is now also 5.
```

## 1. Shallow Copy

A shallow copy creates a new object and copies the values of all properties from the original object. **However**, if the object contains handles to *other* objects, only the handles are copied, not the objects they point to.

- Uses the `new` operator with assignment: `p2 = new p1;`

```systemverilog
class Header;
  int address;
endclass

class Packet;
  int id;
  Header hdr; // Handle to another object

  function new();
    hdr = new();
  endfunction
endclass

Packet p1, p2;
p1 = new();
p1.id = 1;
p1.hdr.address = 32'hAABB;

// SHALLOW COPY
p2 = new p1;
p2.id = 2; // Independent from p1.id

// DANGER: p2.hdr and p1.hdr point to the SAME Header object!
p2.hdr.address = 32'h0000; // Changes p1.hdr.address as well!
```

## 2. Deep Copy

A deep copy creates a completely independent copy of an object, including all nested objects it references. There is no built-in syntax for deep copying; you must write a custom method (usually named `copy()` or `do_copy()`).

```systemverilog
class Header;
  int address;

  function void copy(Header rhs); // rhs = Right Hand Side
    this.address = rhs.address;
  endfunction
endclass

class Packet;
  int id;
  Header hdr;

  function new();
    hdr = new();
  endfunction

  function void copy(Packet rhs);
    this.id = rhs.id;
    this.hdr.copy(rhs.hdr); // Call deep copy on nested object
  endfunction
endclass

// Usage
Packet p1, p2;
p1 = new();
p2 = new(); // Must instantiate first before copying into it
p2.copy(p1); // Deep copy! Nested objects are independent.
```

## 3. Cloning

Cloning is creating a new object and deep copying data into it in one step. UVM provides a standardized `.clone()` method for this. In plain SystemVerilog, you write a function that returns a new handle.

```systemverilog
class Packet;
  // ... properties and copy method ...

  function Packet clone();
    Packet temp = new();
    temp.copy(this);
    return temp;
  endfunction
endclass

// Usage
Packet p1, p2;
p1 = new();
p2 = p1.clone(); // Instantiates AND copies in one line
```

## Visualization: Assignment vs Shallow vs Deep

```mermaid
flowchart TD
    subgraph "Assignment: p2 = p1"
    A1[p1 Handle] --> Obj1{Object A<br>id: 1}
    A2[p2 Handle] --> Obj1
    Obj1 --> H1{Header Obj<br>addr: AABB}
    end

    subgraph "Shallow Copy: p2 = new p1"
    B1[p1 Handle] --> ObjB1{Object A<br>id: 1}
    B2[p2 Handle] --> ObjB2{Object B<br>id: 1}
    ObjB1 --> H2{Header Obj<br>addr: AABB}
    ObjB2 --> H2
    end

    subgraph "Deep Copy: p2.copy(p1)"
    C1[p1 Handle] --> ObjC1{Object A<br>id: 1}
    C2[p2 Handle] --> ObjC2{Object B<br>id: 1}
    ObjC1 --> H3{Header A<br>addr: AABB}
    ObjC2 --> H4{Header B<br>addr: AABB}
    end
```
