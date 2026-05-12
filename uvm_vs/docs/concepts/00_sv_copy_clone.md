# Concept 0: SystemVerilog Copy and Clone

When manipulating transaction objects in UVM, you often need to duplicate them. Understanding how SystemVerilog handles copying is critical to avoid difficult-to-debug pointer aliasing issues.

## Shallow Copy
When you assign one object to another using `new`, SystemVerilog performs a shallow copy.

```systemverilog
packet p2 = new p1;
```
- Primitive properties (ints, bits) are copied by value.
- **Object handles** are copied by reference!
- This means `p2` and `p1` will point to the exact same inner objects. Modifying an inner object in `p2` will also change it in `p1`. This is almost never what you want in UVM!

## Deep Copy
To perform a deep copy, you must explicitly write a `copy()` function that creates new instances of inner objects and copies their values.

```systemverilog
function void copy(packet rhs);
  this.data = rhs.data;
  this.inner_obj = new();
  this.inner_obj.copy(rhs.inner_obj); // Recursively copy
endfunction
```

## Clone
Cloning is a two-step process:
1. Allocate a new object of the correct type.
2. Deep copy the contents into the new object.

UVM relies heavily on cloning, particularly when passing transactions from a monitor to a scoreboard via an analysis port (to prevent the sequence from overwriting the data before the scoreboard processes it).

```systemverilog
function packet clone();
  packet tmp = new();
  tmp.copy(this);
  return tmp;
endfunction
```
