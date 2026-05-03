# Concept 00c: Copy and Clone in SystemVerilog

When dealing with objects containing other objects (like a Sequence Item containing a Payload object), copying requires careful handling to avoid accidental shared state.

## Shallow Copy vs Deep Copy

### Shallow Copy (`new`)
When you copy an object using `obj2 = new obj1;`, SystemVerilog performs a shallow copy. All primitive properties (ints, bits) are copied by value. However, any **object handles** inside the class are copied by reference. This means `obj1` and `obj2` will point to the **same internal objects**.

```mermaid
graph LR
    subgraph Shallow Copy
    A[Pkt1] -->|handle p| C(Payload Object A)
    B[Pkt2] -->|handle p| C
    end
```

### Deep Copy (Custom `copy()` function)
To avoid shared state, we must write a custom `copy` function that explicitly allocates `new` instances for any internal object handles.

```mermaid
graph LR
    subgraph Deep Copy
    D[Pkt1] -->|handle p| F(Payload Object A)
    E[Pkt3] -->|handle p| G(Payload Object B - Copied Data)
    end
```

## The `clone()` Method
The `clone` method is a standard pattern in UVM. It dynamically creates a new object of the same type and calls the deep copy function.

```systemverilog
function uvm_object clone();
  uvm_object tmp = this.create("tmp"); // Factory creation (UVM)
  tmp.copy(this);                      // Deep copy
  return tmp;
endfunction
```
