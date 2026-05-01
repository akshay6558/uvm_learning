# Concept 0: SystemVerilog Copy vs Clone

Understanding how objects are copied in memory is critical for preventing nasty bugs in UVM (especially in sequences and scoreboards).

## 1. Assignment (Copying Handles)

```systemverilog
packet p1 = new();
packet p2;
p2 = p1; // Both p1 and p2 point to the SAME object in memory.
```
*Modifying `p2.addr` will also modify `p1.addr`.*

## 2. Shallow Copy

Creates a new object and copies the properties of the original object into it.

```systemverilog
packet p1 = new();
packet p2 = new p1; // p2 is a NEW object with properties copied from p1
```

**The Danger of Shallow Copy:**
If `p1` contains a handle to *another* object (e.g., `header hdr`), the shallow copy only copies the *handle*. Both `p1.hdr` and `p2.hdr` will point to the same header object!

## 3. Deep Copy

Creates a completely independent copy of the object and all sub-objects nested within it. This must be implemented manually in SystemVerilog.

```systemverilog
// In class packet
function void copy(packet rhs);
  this.data = rhs.data;
  this.hdr.copy(rhs.hdr); // Recursively copy sub-objects!
endfunction
```

## 4. The Clone Method

A `clone()` method creates a new object of the same type and then performs a deep copy into it, returning the handle to the newly created object.

```systemverilog
function packet clone();
  packet p = new();
  p.copy(this);
  return p;
endfunction
```

In UVM, this process is standardized using UVM macros and the `clone()` method provided by `uvm_object`.