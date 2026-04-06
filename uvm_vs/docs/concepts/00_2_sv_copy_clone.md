# SystemVerilog Basics: Copy vs Clone

Understanding how objects are duplicated is critical in SystemVerilog, especially when dealing with transactions in UVM.

## 1. Assignment (Handle Copy)

Assigning one handle to another simply makes both handles point to the **same object** in memory.
Changes made through one handle affect the object seen by the other handle.

```systemverilog
Packet p1, p2;
p1 = new();
p1.data = 10;
p2 = p1; // Both point to same object
p2.data = 20; // p1.data is now also 20
```

## 2. Shallow Copy

A shallow copy creates a **new object** and copies all class properties.
**Crucial Exception:** If a property is a handle to *another* object, only the handle is copied, not the sub-object. They will share the sub-object.

```systemverilog
Packet p1, p2;
p1 = new();
p2 = new p1; // Shallow copy
```

## 3. Deep Copy (Clone)

A deep copy creates a **new object** and recursively creates new objects for all internal handles. The two objects are completely independent.

SystemVerilog does not have a built-in deep copy operator; you must implement a `copy()` or `clone()` method. UVM heavily uses `clone()`.

```systemverilog
class Packet;
  Header hdr; // Internal object handle
  int data;

  function new();
    hdr = new();
  endfunction

  // Custom deep copy method
  function void copy(Packet p);
    this.data = p.data;
    // Deep copy internal object
    this.hdr = new();
    this.hdr.id = p.hdr.id;
  endfunction

  // Custom clone method
  function Packet clone();
    Packet p = new();
    p.copy(this);
    return p;
  endfunction
endclass
```

### Visual Summary

```mermaid
graph TD
    A[Handle p1] -->|Points to| B(Object A)

    C[Assignment p2 = p1] -->|Points to| B

    D[Shallow Copy p3 = new p1] -->|Points to| E(Object B)
    B -.->|Properties Copied| E
    B -->|Shared Sub-Object| F(Sub-Object C)
    E -->|Shared Sub-Object| F

    G[Deep Copy p4 = p1.clone] -->|Points to| H(Object D)
    B -.->|Properties Copied| H
    B -->|Shared Sub-Object| F
    H -->|Independent Sub-Object| I(Sub-Object E)
```
