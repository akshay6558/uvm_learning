# 03. SystemVerilog Copying and Cloning

Understanding how to duplicate objects is crucial in UVM, especially when passing transaction objects (sequence items) between components to avoid accidental modification of the original item.

## 🪞 Shallow Copy vs. Deep Copy

### 1. Assignment (`=`)
Assigning one object handle to another simply creates another pointer to the **same** object in memory.
```systemverilog
Packet p1 = new();
Packet p2 = p1; // p2 and p1 point to the exact same object
```

### 2. Shallow Copy (`new`)
Creates a new object and copies all properties. However, if the class contains handles to other objects, only the handles are copied, not the underlying objects.
```systemverilog
Packet p1 = new();
Packet p2 = new p1; // p2 is a new object, but shares nested objects with p1
```

### 3. Deep Copy
Creates a new object and recursively creates new copies of all nested objects. In SystemVerilog, you typically implement a custom `copy()` method to achieve this.

## 🧬 The `clone()` Methodology

In UVM, the standard practice is to use the `clone()` method. `clone()` creates an entirely new object and then performs a deep copy of the original object's contents into the new object.

```systemverilog
virtual function uvm_object clone();
  // Typically implemented by UVM macros, but logically:
  MyObj new_obj = MyObj::type_id::create("new_obj");
  new_obj.copy(this);
  return new_obj;
endfunction
```

## 🔄 Flow Chart: Object Duplication

```mermaid
flowchart TD
    Start([Start Duplication]) --> Decision{Need Independent Copy?}
    Decision -- No, just pass handle --> Assignment[Use Assignment: p2 = p1]
    Decision -- Yes --> ShallowOrDeep{Are there nested objects?}
    ShallowOrDeep -- No --> Shallow[Use Shallow Copy: p2 = new p1]
    ShallowOrDeep -- Yes --> Clone[Use clone/deep copy method]
    Clone --> CreateNew[Create new instance]
    CreateNew --> CopyPrimitives[Copy primitive types]
    CopyPrimitives --> RecursiveCopy[Recursively copy nested objects]
    RecursiveCopy --> End([Independent Object Created])
    Assignment --> End2([Handles point to same memory])
    Shallow --> End3([Primitives independent, nested shared])
```
