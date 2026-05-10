# Concept 6: Copying Objects - Shallow, Deep, and Clone

When copying objects in SystemVerilog, understanding how handles (pointers) are duplicated is critical to avoid unexpected side effects.

## 1. Assignment (`obj2 = obj1`)
This does NOT copy the object. It only copies the handle. Both `obj1` and `obj2` point to the exact same memory location. Changing `obj2.data` changes `obj1.data`.

## 2. Shallow Copy (`obj2 = new obj1`)
Creates a new object and copies all properties from `obj1` to `obj2`.
- **Primitives** (ints, bits) are copied by value.
- **Handles** (pointers to other objects) are copied as pointers. Both objects will share the inner object!

```systemverilog
class Inner;
  int id;
endclass

class Outer;
  int data;
  Inner inner_obj; // Handle to another object
endclass

// Shallow copy issue:
Outer o1 = new();
o1.inner_obj = new();
Outer o2 = new o1; // Shallow copy

o2.data = 5; // OK: o1.data is unaffected
o2.inner_obj.id = 10; // DANGER: o1.inner_obj.id becomes 10 because they share the Inner object!
```

## 3. Deep Copy (Custom `copy()` Method)
To avoid the shared inner object problem, you must write a custom `copy()` method that recursively copies all inner objects.

```systemverilog
class Outer;
  int data;
  Inner inner_obj;

  function void copy(Outer src);
    this.data = src.data;
    this.inner_obj = new(); // Create new instance!
    this.inner_obj.id = src.inner_obj.id; // Copy properties explicitly
  endfunction
endclass

// Usage:
Outer o2 = new();
o2.copy(o1); // True deep copy
```

## 4. The `clone()` Method
`clone()` is a common UVM pattern. It combines creation and deep copying into a single step, returning a base class handle.

```systemverilog
virtual function BaseClass clone();
  MyClass c = new();
  c.copy(this);
  return c; // Returns the newly created and copied object
endfunction
```
