# Concept 7: Copy and Clone in SystemVerilog

When working with transactions (objects) in a testbench, you often need to create copies (e.g., in a monitor to send to a scoreboard without the original object being modified by the bus). SystemVerilog offers different ways to copy objects, and understanding the difference is critical to avoid hard-to-debug referencing issues.

## 1. Assignment (Not a Copy!)

Assigning an object handle to another just copies the *pointer*, not the underlying object data. Both handles point to the exact same object in memory.

```systemverilog
Packet p1 = new();
Packet p2;
p2 = p1; // p2 points to p1. Changing p2.data changes p1.data!
```

## 2. Shallow Copy

A shallow copy creates a new object and copies all properties from the original object to the new one. **However, if a property is a handle to another object, only the handle is copied, not the nested object.**

Syntax: `obj2 = new obj1;`

```mermaid
graph LR
    subgraph Shallow Copy Issue
    P1[Packet 1] --> D1(Data: 5)
    P1 --> H1[Header Object]

    P2[Packet 2] --> D2(Data: 5)
    P2 -.-> H1
    end
    style H1 fill:#f9f,stroke:#333,stroke-width:2px
```
*In a shallow copy, both Packet 1 and Packet 2 share the exact same Header Object.*

## 3. Deep Copy (The Correct Way)

A deep copy creates a new object and recursively creates copies of all nested objects. In UVM, this is typically implemented by writing a custom `copy()` method or using UVM macros (``uvm_field_*`) which handle deep copying for you.

```systemverilog
class Header;
  int id;
  function Header copy();
    Header h = new();
    h.id = this.id;
    return h;
  endfunction
endclass

class Packet;
  int data;
  Header hdr;

  function new();
    hdr = new();
  endfunction

  // Custom deep copy method
  function Packet copy();
    Packet p = new();
    p.data = this.data;
    p.hdr = this.hdr.copy(); // Explicitly copy nested object
    return p;
  endfunction
endclass
```

## 4. Clone

"Cloning" is a common pattern in UVM. It means:
1. Create a new object of the same type.
2. Deep copy the contents into the new object.
3. Return the handle to the new object.

UVM provides a built-in `clone()` method for all `uvm_object`s that relies on the `copy()` implementation.
