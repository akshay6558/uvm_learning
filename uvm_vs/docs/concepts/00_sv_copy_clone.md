# Concept 00: Shallow vs. Deep Copy & Clone

Understanding how objects are copied is critical in SystemVerilog to avoid unintended data modification.

## 🪞 Shallow Copy

A shallow copy creates a new object and copies the properties. However, if the object contains handles to *other* objects, only the handles are copied, not the nested objects. Both the original and the copy will point to the same nested objects.

```systemverilog
class Nested; int data; endclass
class Top; Nested n; endclass

Top t1 = new();
t1.n = new();
Top t2 = new t1; // Shallow copy!
```

### Shallow Copy Visualization

```mermaid
graph LR
    subgraph Handles
        t1[Top t1]
        t2[Top t2]
    end

    subgraph Memory
        top1[Top Object 1]
        top2[Top Object 2]
        nest1[Nested Object]
    end

    t1 --> top1
    t2 --> top2
    top1 -->|Handle n| nest1
    top2 -->|Handle n| nest1

    style nest1 fill:#ff9999,stroke:#333,stroke-width:2px
```
*Warning: Modifying `t2.n.data` will also change `t1.n.data`!*

## 🕳️ Deep Copy

A deep copy creates a completely independent copy of the object and all its nested objects. This must be implemented manually by writing a `copy()` function.

```systemverilog
class Top;
  Nested n;
  function void copy(Top rhs);
    this.n = new();
    this.n.data = rhs.n.data;
  endfunction
endclass
```

### Deep Copy Visualization

```mermaid
graph LR
    subgraph Handles
        t1[Top t1]
        t2[Top t2]
    end

    subgraph Memory
        top1[Top Object 1]
        top2[Top Object 2]
        nest1[Nested Object 1]
        nest2[Nested Object 2]
    end

    t1 --> top1
    t2 --> top2
    top1 -->|Handle n| nest1
    top2 -->|Handle n| nest2

    style nest1 fill:#99ff99,stroke:#333,stroke-width:2px
    style nest2 fill:#99ff99,stroke:#333,stroke-width:2px
```

## 🧬 The `clone()` Method

A `clone()` method is a common pattern that combines object allocation (`new()`) and deep copying (`copy()`) into a single step. It usually returns a base class handle.

```systemverilog
class Packet;
  virtual function Packet clone();
    Packet p = new();
    p.copy(this);
    return p;
  endfunction
endclass
```
