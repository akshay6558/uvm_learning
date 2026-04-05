# Object Copying & Cloning in SystemVerilog and UVM

Understanding how objects are duplicated is a very common source of bugs in UVM testbenches.

## 1. Handle Assignment (Not a Copy)

When you assign one handle to another, you are NOT creating a new object. You are just creating another pointer to the *same* object in memory.

```systemverilog
Packet p1 = new();
p1.data = 5;
Packet p2 = p1; // Handle assignment!
p2.data = 10;
$display(p1.data); // Prints 10!
```

```mermaid
graph LR
    A[Handle `p1`] --> C((Object in Memory\ndata = 10))
    B[Handle `p2`] --> C
```

## 2. Shallow Copy

A shallow copy creates a new object and copies all class properties. **However**, if the class contains handles to *other* objects, only the handles are copied, not the underlying nested objects.

```systemverilog
Packet p1 = new();
Packet p2 = new p1; // Shallow copy
```

```mermaid
graph TD
    subgraph Memory Space
        O1((Object 1\nheader_handle))
        O2((Object 2\nheader_handle))
        H((Nested Header Object))
    end
    Handle_p1 --> O1
    Handle_p2 --> O2
    O1 --> H
    O2 --> H
    style H fill:#ff9999
    %% Both objects point to the SAME nested header!
```

## 3. Deep Copy

A deep copy creates a new object and recursively creates new copies of all nested objects. SystemVerilog doesn't have a built-in deep copy; you must write a `copy()` method yourself.

```mermaid
graph TD
    subgraph Memory Space
        O1((Object 1\nheader_handle))
        O2((Object 2\nheader_handle))
        H1((Nested Header 1))
        H2((Nested Header 2))
    end
    Handle_p1 --> O1
    Handle_p2 --> O2
    O1 --> H1
    O2 --> H2
    style H1 fill:#99ff99
    style H2 fill:#99ff99
    %% Completely independent objects!
```

## 4. The UVM `clone()` Method

UVM uses the factory pattern. To safely duplicate an object without knowing its exact derived type at compile time, UVM provides the `clone()` method.

`clone()` works in two steps:
1.  **Create:** Uses the factory to create a new object of the exact same type.
2.  **Copy:** Calls the user-defined `do_copy()` method to perform a deep copy of the properties.

```systemverilog
// UVM clone usage:
uvm_object obj;
$cast(obj, req.clone()); // req is cloned, result is cast to obj
```
