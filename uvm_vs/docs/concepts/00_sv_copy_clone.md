# SystemVerilog Copy vs Clone

Understanding how objects are copied is critical to avoid bugs where multiple handles point to the same unintended object.

## Shallow Copy

Copies the top-level properties of an object. If a property is a handle to another object, only the handle is copied (both objects now point to the same sub-object).

```systemverilog
Packet p1 = new();
Packet p2 = new p1; // Shallow copy
```

## Deep Copy (Clone)

Copies the top-level properties AND creates new copies of any nested objects. You must implement this manually in SystemVerilog, usually via a `copy()` function. UVM standardizes this.

```systemverilog
class Packet;
  Header h;
  function void copy(Packet p);
    this.h = new();
    this.h.copy(p.h); // Deep copy
  endfunction
endclass
```

## Memory Map Visualization

```mermaid
graph LR
    subgraph Shallow Copy
        Handle_P1 --> Obj_A[Packet Object A]
        Handle_P2 --> Obj_A
        Obj_A --> SubObj[Header Object]
    end

    subgraph Deep Copy
        Handle_P3 --> Obj_B[Packet Object B]
        Handle_P4 --> Obj_C[Packet Object C]
        Obj_B --> SubObj_B[Header Object 1]
        Obj_C --> SubObj_C[Header Object 2]
    end
```
