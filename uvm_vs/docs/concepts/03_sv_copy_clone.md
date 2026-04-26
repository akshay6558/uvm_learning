# SystemVerilog Object Copying and Cloning

Understanding how to properly duplicate objects is a critical skill in SystemVerilog and UVM, especially when passing transactions between sequences, drivers, monitors, and scoreboards.

## Assignment vs Copying

### Handle Assignment
When you assign one class variable to another, you are **not** copying the object itself. You are only copying the *handle* (the pointer). Both variables now point to the exact same object in memory.

```systemverilog
class Packet;
  int id;
endclass

Packet p1 = new();
p1.id = 1;

Packet p2;
p2 = p1;        // Handle assignment! p2 points to the SAME object as p1.
p2.id = 2;      // Changing p2 also changes p1.
// p1.id is now 2.
```

---

## Shallow Copy

A shallow copy creates a new object and copies all the properties of the original object into the new one.
- Value types (ints, bits, etc.) are copied.
- However, if the object contains handles to *other* objects, only the handles are copied, not the nested objects themselves. Both the original and the new object will point to the same nested objects.

In SystemVerilog, shallow copy is done using the `new` operator with an argument.

```systemverilog
class Header;
  int address;
endclass

class Packet;
  int data;
  Header hdr;

  function new();
    hdr = new();
  endfunction
endclass

Packet p1 = new();
p1.data = 10;
p1.hdr.address = 100;

Packet p2 = new p1;    // Shallow Copy

p2.data = 20;          // Safe: p1.data is still 10.
p2.hdr.address = 200;  // Danger! This changes p1.hdr.address too!
```

---

## Deep Copy

A deep copy creates a new object, copies all value types, and recursively creates new copies of any nested objects. The new object and the original object are completely independent in memory.

SystemVerilog does not have a built-in deep copy operator. You must implement it manually, usually by defining a `copy()` function in your class. UVM provides macros (`` `uvm_object_utils `` and `` `uvm_field_* ``) to automate this, or you can implement the `do_copy()` virtual method.

### Custom Deep Copy Example

```systemverilog
class Header;
  int address;

  function void copy(Header rhs);
    this.address = rhs.address;
  endfunction
endclass

class Packet;
  int data;
  Header hdr;

  function new();
    hdr = new();
  endfunction

  // Custom deep copy method
  function void copy(Packet rhs);
    this.data = rhs.data;
    this.hdr.copy(rhs.hdr); // Call copy on nested object
  endfunction
endclass

Packet p1 = new();
p1.data = 10;
p1.hdr.address = 100;

Packet p2 = new();
p2.copy(p1);           // Deep Copy

p2.data = 20;          // p1.data is still 10.
p2.hdr.address = 200;  // p1.hdr.address is still 100. Completely independent!
```

---

## Cloning

Cloning is the process of creating an exact copy of an object *without knowing its exact type at compile time*. This is highly dependent on polymorphism.

It essentially combines allocation (`new`) and deep copying into a single step, returning a base class handle to the newly created and copied object.

### Custom Clone Example

```systemverilog
class Packet;
  int data;

  virtual function void copy(Packet rhs);
    this.data = rhs.data;
  endfunction

  // Custom clone method
  virtual function Packet clone();
    Packet c = new();
    c.copy(this);
    return c;
  endfunction
endclass
```

*Note: In UVM, the `clone()` method is built into `uvm_object` and handles both allocation and calling `do_copy()` automatically.*
