# Concept 4: Object Copying and Cloning

## The Assignment Trap
In SystemVerilog, assigning one handle to another does **NOT** copy the object. It just creates two pointers to the exact same object in memory.

```systemverilog
packet p1 = new();
packet p2 = p1; // Danger! p2 and p1 point to the same object!
p2.addr = 0xFFFF; // This also changes p1.addr
```

## Shallow Copy vs Deep Copy

### 1. Shallow Copy
Copies all properties at the first level. If a property is a handle to another object, only the handle is copied (not the underlying object).
- Syntax: `p2 = new p1;`

```mermaid
graph TD
    subgraph "Shallow Copy"
        P1[Packet 1] --> S1(Header Object A)
        P2[Packet 2] --> S1
    end
```

### 2. Deep Copy
Copies all properties, AND recursively copies any objects pointed to by handles. Both objects are completely independent.
- Implementation: Usually done via a custom `copy()` method.

```mermaid
graph TD
    subgraph "Deep Copy"
        P1[Packet 1] --> H1(Header Object A)
        P2[Packet 2] --> H2(Header Object B - Identical to A)
    end
```

## The `clone()` Pattern
In UVM, you often need to create a new object that is an exact deep copy of an existing one. The standard pattern is a `clone()` function that internally allocates memory and then calls `copy()`.

```systemverilog
class packet;
  int id;

  virtual function void copy(packet rhs);
    this.id = rhs.id;
  endfunction

  virtual function packet clone();
    packet c = new();
    c.copy(this);
    return c;
  endfunction
endclass
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1. Never pass transaction handles directly into scoreboards; always `clone()` them first, otherwise the driver might overwrite the data before the scoreboard processes it!
