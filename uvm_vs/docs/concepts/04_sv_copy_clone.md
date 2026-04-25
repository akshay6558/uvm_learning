# Concept 04: SystemVerilog Copy vs. Clone

Understanding how objects are duplicated in memory is critical for UVM, especially when storing transactions in a scoreboard or passing them through analysis ports.

## The Problem with Assignment (=)
If you just use the assignment operator `b = a` for objects, you are **not** creating a new object. You are just creating a new handle pointing to the **same** object in memory.

```systemverilog
packet a = new();
packet b;
b = a; // 'b' points to 'a'. Changing b.data changes a.data!
```

## 1. Shallow Copy (The `new` Operator)
A shallow copy creates a new object and copies the top-level properties from the original object.
**However**, if the original object contains handles to *other* objects, only the handles are copied, not the underlying objects.

```systemverilog
class Inner; int val = 5; endclass
class Outer; Inner in_obj = new(); int id = 1; endclass

Outer a = new();
Outer b;
b = new a; // Shallow copy

b.id = 2; // a.id is still 1 (Primitive type - copied)
b.in_obj.val = 10; // a.in_obj.val becomes 10! (Object handle - shared)
```

## 2. Deep Copy (Custom `copy()` Method)
A deep copy ensures that a completely new object is created, and all nested objects are also completely duplicated. SystemVerilog doesn't do this automatically; you must write a `copy()` function. UVM automates this via the `uvm_field` macros or `do_copy()` methods.

```systemverilog
class Outer;
  Inner in_obj = new();
  int id;

  function void copy(Outer src);
    this.id = src.id;
    this.in_obj = new(); // Create new inner object
    this.in_obj.val = src.in_obj.val; // Copy inner values
  endfunction
endclass
```

## 3. Clone (Virtual Copy)
A clone operation is a two-step process:
1. Allocate memory (create a new object).
2. Deep copy the data.
It's often implemented as a `virtual` function returning a base class handle, allowing polymorphic copying.

```systemverilog
class base_item;
  virtual function base_item clone();
    base_item c = new();
    c.copy(this);
    return c;
  endfunction
endclass
```
