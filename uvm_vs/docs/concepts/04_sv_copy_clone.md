# Copy, Deep Copy, and Clone in SystemVerilog

Understanding how objects are copied in memory is crucial to avoid unintended side effects where modifying one object accidentally modifies another.

## 1. Handle Assignment (Not a Copy)

When you assign one handle to another, you do **not** copy the object. You just create a second pointer to the same object.

```mermaid
graph LR
    H1[Handle A] --> Obj(Object Memory)
    H2[Handle B] --> Obj
```

```systemverilog
Packet p1, p2;
p1 = new();
p2 = p1; // p2 points to the SAME object as p1
p2.data = 5; // Changes p1.data as well!
```

## 2. Shallow Copy (`new`)

A shallow copy creates a new object and copies the properties. However, if the object contains handles to *other* objects, only the handles are copied, not the nested objects.

```mermaid
graph TD
    subgraph Original
    A[Handle p1] --> B[Object]
    B --> C[Inner Handle]
    C --> D[Inner Object Memory]
    end

    subgraph Shallow Copy
    X[Handle p2] --> Y[New Object]
    Y --> Z[Inner Handle]
    Z --> D
    end
```

```systemverilog
p2 = new p1; // Shallow copy
```

## 3. Deep Copy

A deep copy creates a new object and recursively copies all nested objects. SystemVerilog does not have a built-in deep copy; you must implement it yourself.

```mermaid
graph TD
    subgraph Original
    A[Handle p1] --> B[Object]
    B --> C[Inner Handle]
    C --> D[Inner Object Memory]
    end

    subgraph Deep Copy
    X[Handle p2] --> Y[New Object]
    Y --> Z[New Inner Handle]
    Z --> W[New Inner Object Memory]
    end
```

```systemverilog
class Packet;
  InnerClass inner;

  function void copy(Packet rhs);
    this.inner = new();
    this.inner.copy(rhs.inner); // Recursively copy
  endfunction
endclass
```

## 4. The Clone Pattern (UVM Standard)

The `clone()` pattern combines allocation and deep copying in one step. It usually returns a base class handle, which must be cast ($cast) back to the derived class.

```systemverilog
class Packet;
  virtual function Packet clone();
    Packet p = new();
    p.copy(this);
    return p;
  endfunction
endclass
```
