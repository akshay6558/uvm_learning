# Concept 3: SystemVerilog Copy vs. Clone

Understanding how objects are duplicated is critical in UVM, especially when passing sequence items around.

## The Handle Assignment (=)
Assigning a handle to another handle **does not create a new object**. It just creates another pointer to the *same* object.

```systemverilog
Packet p1 = new();
Packet p2 = p1; // p2 points to the SAME object as p1
p2.data = 10;   // p1.data is now also 10
```

## Shallow Copy (new)
Creates a new object and copies all properties. However, if a property is a handle to *another* object, only the handle is copied (they share the inner object).

```systemverilog
Packet p1 = new();
p1.inner_obj = new();
Packet p2 = new p1; // Shallow copy
// p2 is a new object, but p2.inner_obj points to the SAME object as p1.inner_obj
```

## Deep Copy (Custom copy method)
Creates a completely independent copy, including all nested objects. In UVM, this is implemented using the `do_copy()` mechanism.

```systemverilog
class Packet;
  int data;
  InnerObj inner;

  function void copy(Packet rhs);
    this.data = rhs.data;
    // Must explicitly create new inner object and copy it
    this.inner = new();
    this.inner.copy(rhs.inner);
  endfunction
endclass
```

## Clone
Cloning is the process of creating a new object *and* performing a deep copy in one step. It's often implemented by allocating a new object and then calling the `copy()` method.

```systemverilog
class Packet;
  // ... properties and copy method ...

  function Packet clone();
    Packet c = new();
    c.copy(this);
    return c;
  endfunction
endclass
```
