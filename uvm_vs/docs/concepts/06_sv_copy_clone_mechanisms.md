# Copy vs. Clone in SystemVerilog & UVM

Understanding the difference between shallow copy, deep copy, and the UVM `clone()` methodology is critical for avoiding subtle bugs where multiple objects accidentally share the same sub-objects.

## 1. Assignment (`=`)

Assigning a class handle to another handle **does not copy the object**. It only copies the pointer. Both handles now point to the exact same memory location.

```mermaid
flowchart LR
    HandleA["Handle A"] --> Object1["Object in Memory\nid=1, data=10"]
    HandleB["Handle B"] --> Object1
```

## 2. Shallow Copy (`new`)

SystemVerilog provides a shallow copy mechanism using the `new` operator:
`handle_B = new handle_A;`

- Primitive properties (int, bit) are copied by value.
- **Object handles (nested classes) are copied by reference.** Both the original and the new object will point to the same nested object.

```mermaid
flowchart LR
    subgraph Original
        ObjA["Object A\n(id=1)"] --> Nested["Nested Object\n(config)"]
    end

    subgraph Shallow Copy
        ObjB["Object B\n(id=1)"] -. "Shared Reference" .-> Nested
    end

    style Nested fill:#ff9999,stroke:#333,stroke-width:2px
```
*If Object B changes the config, Object A's config also changes!*

## 3. Deep Copy

A deep copy creates a completely independent copy of the object and all its nested sub-objects. SystemVerilog does not have a built-in deep copy; you must write a custom `copy()` method.

```mermaid
flowchart LR
    subgraph Original
        ObjA["Object A\n(id=1)"] --> NestedA["Nested Object A\n(config)"]
    end

    subgraph Deep Copy
        ObjB["Object B\n(id=1)"] --> NestedB["Nested Object B\n(config)"]
    end
```
*Modifying Object B has no effect on Object A.*

## 4. The UVM `clone()` Methodology

UVM uses a specific pattern to duplicate objects, combining instantiation and deep copying into a single `clone()` method.

The `clone()` method usually looks like this under the hood (implemented via UVM macros like `uvm_object_utils`):
1. **Create:** Allocate a new object of the same type.
2. **Copy:** Call the deep `copy()` method to transfer values.
3. **Return:** Return the handle to the newly created, fully populated object.

### Why do we need `clone()` in UVM?
When a Sequence generates a `uvm_sequence_item` and sends it to the Driver, if the Sequence modifies the item for the *next* transaction before the Driver finishes with the *first* one, data gets corrupted (because they share the handle).

Therefore, Sequencers often pass a **clone** of the item to the Driver, or Scoreboards will **clone** the item received from the Monitor before storing it.
