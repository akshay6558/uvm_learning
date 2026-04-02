# Concept 2: SystemVerilog Object-Oriented Programming (OOP)

## Classes and Objects

In SystemVerilog, a **class** is a blueprint, and an **object** is a specific instance of that blueprint.
When you declare a class variable, you are creating a **handle** (similar to a pointer). The object itself doesn't exist until you call `new()`.

```systemverilog
class Packet;
  int data;
endclass

Packet p1;       // p1 is just a handle, currently null
p1 = new();      // Now p1 points to a real object in memory
```

## Shallow Copy vs. Deep Copy

Understanding how objects are copied is critical in verification to avoid unintended side effects.

### 1. Shallow Copy

A shallow copy copies the class properties from one object to another. **However, if the class contains handles to other objects, only the handles are copied, not the objects they point to.**

```systemverilog
Packet p2 = new p1; // Shallow copy syntax
```

```mermaid
graph TD
    subgraph "Memory"
        obj1[Packet Object 1<br/>data: 10]
        obj2[Packet Object 2<br/>data: 10]
        inner[Inner Object<br/>val: 5]
    end

    p1[Handle p1] --> obj1
    p2[Handle p2] --> obj2

    obj1 -->|inner_handle| inner
    obj2 -->|inner_handle| inner

    classDef note fill:#f9f,stroke:#333,stroke-width:2px;
    note1(Both point to same Inner Object!):::note
    inner -.-> note1
```

### 2. Deep Copy

A deep copy creates a completely new object and recursively copies all properties, including instantiating new copies of any inner objects. SystemVerilog doesn't have a built-in deep copy; you must write a custom `copy()` function.

```systemverilog
function Packet copy();
  Packet p = new();
  p.data = this.data;
  p.inner_obj = this.inner_obj.copy(); // Recursively call copy!
  return p;
endfunction
```

```mermaid
graph TD
    subgraph "Memory"
        obj1[Packet Object 1<br/>data: 10]
        obj2[Packet Object 2<br/>data: 10]
        inner1[Inner Object 1<br/>val: 5]
        inner2[Inner Object 2<br/>val: 5]
    end

    p1[Handle p1] --> obj1
    p2[Handle p2] --> obj2

    obj1 -->|inner_handle| inner1
    obj2 -->|inner_handle| inner2

    classDef note fill:#bbf,stroke:#333,stroke-width:2px;
    note2(Independent Inner Objects!):::note
    inner2 -.-> note2
```

## Clone

Cloning is a two-step process:
1. Create a new object of the same type.
2. Copy the contents (usually a deep copy) into the new object.

```systemverilog
function Packet clone();
  return this.copy();
endfunction
```
