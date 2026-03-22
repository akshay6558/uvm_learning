# Concept 3: Deep Copy, Shallow Copy, and Clone

Understanding object copying in SystemVerilog is crucial to avoid unintended side effects, especially when handling transactions in UVM.

## 1. Assignment (Handle Copy)

Assigning an object handle to another simply copies the *reference* (the address), not the actual object data. Both handles point to the same memory location.

```systemverilog
Packet p1 = new();
p1.data = 10;
Packet p2 = p1; // Handle copy
p2.data = 20;   // Changes p1's data too!
```

```mermaid
graph LR
    H1(p1 Handle) --> O(Object in Memory\nData: 20)
    H2(p2 Handle) --> O
```

## 2. Shallow Copy (`new`)

A shallow copy creates a new object and copies the non-object fields (primitives like `int`, `bit`). However, any object handles inside the class are copied by reference.

```systemverilog
class NestedObj;
  int id;
endclass

class Packet;
  int data;
  NestedObj nest = new();
endclass

Packet p1 = new();
p1.data = 10;
p1.nest.id = 1;

Packet p2 = new p1; // Shallow Copy

p2.data = 20;     // p1.data is still 10 (Primitives copied)
p2.nest.id = 2;   // p1.nest.id becomes 2! (Handles shared)
```

```mermaid
graph TD
    subgraph p1 Memory Space
        P1(Packet p1) --> D1[data: 10]
        P1 --> N_Handle(nest Handle)
    end

    subgraph p2 Memory Space
        P2(Packet p2) --> D2[data: 20]
        P2 --> N_Handle2(nest Handle)
    end

    subgraph Shared Space
        N_Handle --> N_Obj(NestedObj\nid: 2)
        N_Handle2 --> N_Obj
    end
```

## 3. Deep Copy

A deep copy duplicates the object and all sub-objects recursively. In UVM, this is standard practice implemented via the `do_copy()` method.

```systemverilog
class Packet;
  int data;
  NestedObj nest = new();

  function void copy(Packet rhs);
    this.data = rhs.data;
    this.nest = new();
    this.nest.id = rhs.nest.id; // Manual deep copy
  endfunction
endclass

Packet p1, p2;
p1 = new(); p2 = new();
p2.copy(p1); // Deep Copy
```

```mermaid
graph TD
    subgraph p1 Memory Space
        P1(Packet p1) --> D1[data: 10]
        P1 --> N_Handle(nest Handle)
        N_Handle --> N_Obj1(NestedObj\nid: 1)
    end

    subgraph p2 Memory Space
        P2(Packet p2) --> D2[data: 10]
        P2 --> N_Handle2(nest Handle)
        N_Handle2 --> N_Obj2(NestedObj\nid: 1)
    end
```

## 4. Clone

Cloning is creating a completely new object of the same type and then performing a deep copy into it. UVM provides a built-in `.clone()` method.

```systemverilog
// UVM style cloning
Packet p1 = Packet::type_id::create("p1");
Packet p2;

$cast(p2, p1.clone()); // Creates new object AND deep copies
```
