# Shallow Copy, Deep Copy, and Clone

Understanding how objects are copied in SystemVerilog is critical to prevent accidental data corruption in testbenches, especially when dealing with transactions in UVM.

## 1. Handle Assignment (Not a copy!)

When you assign one handle to another, you are NOT copying the object. Both handles point to the exact same memory location.

```systemverilog
Packet p1 = new();
Packet p2 = p1; // p2 points to the SAME object as p1
p2.data = 5;    // This changes p1.data as well!
```

## 2. Shallow Copy

A shallow copy creates a new object and copies the properties from the original object to the new one. **However, if the properties are object handles, it only copies the handles, not the objects they point to.**

```systemverilog
Packet p1 = new();
Packet p2 = new p1; // Shallow copy
```

## 3. Deep Copy (The `copy()` method)

To ensure that nested objects are also copied, you must implement a custom `copy()` method. A deep copy creates new instances for all nested objects.

## 4. The `clone()` Pattern

In UVM, you often need to create an exact copy of an object without knowing its specific type (e.g., inside a sequence or driver using a base class handle). The `clone()` pattern solves this: it creates a new object of the same type and then calls `copy()`.

```systemverilog
virtual function BaseObject clone();
  BaseObject obj_copy = new(); // Or use factory in UVM
  obj_copy.copy(this);
  return obj_copy;
endfunction
```

## Visualizing Copy Types

```mermaid
flowchart TD
    subgraph Original Object
        O1(Packet p1\n data=10) --> H1[Nested Obj Handle]
        H1 --> N1(NestedObj A)
    end

    subgraph Shallow Copy
        O2(Packet p2 = new p1\n data=10) --> H2[Nested Obj Handle]
        H2 --> N1
        note1["Nested object is SHARED!"]
    end

    subgraph Deep Copy
        O3(Packet p3\n p3.copy(p1)\n data=10) --> H3[Nested Obj Handle]
        H3 --> N2(NestedObj B\n Exact copy of A)
        note2["Nested object is INDEPENDENT!"]
    end
```
