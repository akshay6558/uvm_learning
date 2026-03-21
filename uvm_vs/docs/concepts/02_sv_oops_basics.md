# SystemVerilog Object-Oriented Programming (OOP) Basics

## 1. Classes, Objects, and Handles

*   **Class:** A blueprint or template. It defines the properties (variables) and methods (functions/tasks) that an object will have. It's a user-defined data type.
*   **Object:** An instance of a class. It represents actual memory allocated based on the class blueprint.
*   **Handle:** A pointer to an object. When you declare a class variable, you are creating a handle, not the object itself. The handle is initially `null` until it points to an allocated object.

```systemverilog
class Transaction;
  rand bit [31:0] addr;
  rand bit [31:0] data;

  function void display();
    $display("Addr: %0h, Data: %0h", addr, data);
  endfunction
endclass

module top;
  initial begin
    Transaction tr; // 'tr' is a handle, currently null. No memory allocated yet.
    tr = new();     // 'new()' allocates memory for a Transaction object. 'tr' now points to it.
    tr.addr = 32'hA;
    tr.display();
  end
endmodule
```

## 2. Constructors (`new()`)

The `new()` function is a special method called a constructor. It is responsible for:
1.  Allocating memory for the new object.
2.  Initializing the object's properties to their default values (or user-defined initial values).
3.  Returning a handle to the newly created object.

You can define a custom `new()` function in your class to pass initial arguments:

```systemverilog
class Packet;
  int id;
  function new(int init_id);
    id = init_id;
  endfunction
endclass

// Usage
Packet p = new(5);
```

## 3. Assignment vs. Copying

It's critical to understand the difference between assigning a handle and copying an object.

### Handle Assignment
When you assign one handle to another, you are NOT creating a new object. Both handles now point to the **same** object in memory. Changing the object through one handle changes it for the other.

```systemverilog
Transaction tr1 = new();
Transaction tr2;
tr2 = tr1; // tr1 and tr2 point to the same object!
```

### Shallow Copy
A shallow copy creates a new object and copies the values of the properties from the original object. **However**, if the original object contains handles to *other* objects, only the handles are copied, not the underlying objects. Therefore, both the original and the new object will share references to those internal objects.

SystemVerilog uses the `new` operator with an existing handle for a shallow copy.

```systemverilog
class Header;
  int length;
endclass

class Packet;
  int id;
  Header hdr;
  function new();
    hdr = new();
  endfunction
endclass

Packet p1 = new();
p1.id = 1;
p1.hdr.length = 10;

Packet p2 = new p1; // Shallow copy
// p2 is a new Packet object. p2.id is 1.
// BUT p2.hdr and p1.hdr point to the SAME Header object!
```

### Deep Copy
A deep copy creates a new object and recursively creates new copies of all objects referenced within it. To implement a deep copy, you typically write a custom `copy()` method.

```systemverilog
class Packet;
  int id;
  Header hdr;

  function new();
    hdr = new();
  endfunction

  function Packet copy();
    Packet temp = new();
    temp.id = this.id;
    // Deep copy: Create a new Header object and copy its contents
    temp.hdr = new();
    temp.hdr.length = this.hdr.length;
    return temp;
  endfunction
endclass

Packet p1 = new();
Packet p2 = p1.copy(); // Deep copy: p1 and p2 are completely independent
```

### Clone (UVM Context)
In UVM, you often see `clone()`. Cloning is a standard UVM virtual method that combines creation and copying. It uses the factory to create a new object of the same type and then calls `do_copy()` (which you implement as a deep copy) to duplicate the contents.

## 4. Inheritance and Polymorphism

*   **Inheritance:** Allows a new class (subclass/child) to inherit properties and methods from an existing class (superclass/parent) using the `extends` keyword.
*   **Polymorphism:** The ability to use a parent class handle to point to a child class object. If a method is declared `virtual` in the parent class and overridden in the child class, calling that method through the parent handle will execute the *child's* version of the method. This is fundamental to UVM's flexibility.

```systemverilog
class BasePacket;
  virtual function void print();
    $display("Base Packet");
  endfunction
endclass

class ExtendedPacket extends BasePacket;
  virtual function void print(); // Overrides parent method
    $display("Extended Packet");
  endfunction
endclass

module top;
  initial begin
    BasePacket base_h;
    ExtendedPacket ext_h = new();

    base_h = ext_h; // Polymorphism: Parent handle points to child object
    base_h.print(); // Output: "Extended Packet" (because print is virtual)
  end
endmodule
```
