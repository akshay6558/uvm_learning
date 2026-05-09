# Concept 7: SystemVerilog Copy & Clone

## The Copy Assignment Trap
Assigning one handle to another does **not** copy the object. It just creates two handles pointing to the exact same object.

```systemverilog
Packet p1 = new();
Packet p2 = p1; // p2 and p1 point to the SAME object!
```

## Shallow Copy
Creates a new object and copies all properties. However, if properties are object handles, it only copies the handles (not the nested objects).

```systemverilog
Packet p2 = new p1; // Shallow copy
```

## Deep Copy
To perform a deep copy, you must explicitly write a `copy()` method that instantiates new nested objects.

```systemverilog
class Packet;
  Header h;
  int data;

  function void copy(Packet rhs);
    this.data = rhs.data;
    this.h = new();
    this.h.copy(rhs.h); // Deep copy of nested object
  endfunction
endclass
```

## Clone (UVM Style)
A `clone()` method allocates a new object and then calls `copy()`.

```systemverilog
virtual function Packet clone();
  Packet p = new();
  p.copy(this);
  return p;
endfunction
```
