# Concept 4: Object Copying and Cloning

Understanding how objects are copied in SystemVerilog is fundamental, especially when dealing with transactions in UVM.

## 1. Handle Assignment (Not a Copy)
Assigning one object handle to another simply creates a new reference to the **same** object in memory. Modifying one will modify the other.

```systemverilog
Packet p1 = new();
Packet p2 = p1; // p2 points to the same object as p1
```

## 2. Shallow Copy
A shallow copy creates a new object and copies the **top-level** properties. However, if the object contains handles to *other* objects, only the handles are copied, not the nested objects themselves.

```systemverilog
Packet p2 = new p1; // Shallow copy syntax
```

```mermaid
flowchart LR
    subgraph Shallow Copy
        P1[Packet 1] --> |Handle| nested[Nested Object]
        P2[Packet 2] --> |Handle copied| nested
    end
```

## 3. Deep Copy
A deep copy creates a new object and recursively copies **all nested objects**. This ensures the new object is completely independent of the original. SystemVerilog does not have a built-in deep copy operator; you must implement it manually via a `copy()` function.

```mermaid
flowchart LR
    subgraph Deep Copy
        P1[Packet 1] --> |Handle| nested1[Nested Object 1]
        P2[Packet 2] --> |Handle| nested2[Nested Object 2]
    end
```

### Implementing Deep Copy
Standard practice involves writing a virtual `copy()` method.

```systemverilog
class NestedObj;
  int id;
  function void copy(NestedObj rhs);
    this.id = rhs.id;
  endfunction
endclass

class Packet;
  int data;
  NestedObj nested;

  function new();
    nested = new();
  endfunction

  virtual function void copy(Packet rhs);
    this.data = rhs.data;
    this.nested.copy(rhs.nested); // Recursively copy nested object
  endfunction
endclass
```

## 4. Cloning
Cloning is the process of creating a new object of the same type and then copying the contents into it. It combines instantiation (`new`) and deep copying (`copy`). UVM uses this extensively.

```systemverilog
virtual function Packet clone();
  Packet c = new();
  c.copy(this);
  return c;
endfunction
```
