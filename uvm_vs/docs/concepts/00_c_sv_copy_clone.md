# SystemVerilog Copy vs Clone

Understanding the difference between shallow and deep copying is critical to avoid insidious bugs in UVM testbenches where objects share unintended state.

## 1. Shallow Copy
Using `new` to copy an object creates a shallow copy. Primitives are copied, but handles to sub-objects are simply copied by reference, meaning both the original and the new object point to the *exact same* sub-object.

```mermaid
graph LR
    P1["Packet 1"] --> H1["Header Object"]
    P2["Packet 2 (Shallow Copy)"] -.->|Points to same sub-object| H1
```

## 2. Deep Copy (Clone Pattern)
A deep copy duplicates both the top-level object AND all of its sub-objects recursively. In SystemVerilog, this is manually implemented using a custom `copy()` method. The `clone()` pattern wraps the creation and deep copy into a single step.

```mermaid
graph LR
    P1["Packet 1"] --> H1["Header Object 1"]
    P3["Packet 3 (Clone)"] --> H2["Header Object 2 (New)"]
```

### The UVM Way
UVM heavily relies on the clone pattern. UVM objects have built-in `copy()` and `clone()` methods (via macros like `uvm_object_utils`) to automate deep copying safely.

### Practice Files
*   `phase0_sv_foundation/sv_copy_clone.sv`
