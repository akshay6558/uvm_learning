# Checkpoint 00 Solutions: SystemVerilog Fundamentals

## ✅ Answer 1: OOP Basics
- **Class:** A template or blueprint that defines properties and methods. It occupies no memory until instantiated.
- **Object:** An actual instance of a class, created using the `new()` constructor, which resides in memory.
- **Handle:** A pointer/reference variable used to point to an object in memory so that you can interact with it.

## ✅ Answer 2: Shallow vs Deep Copy
The value of `o1.in.x` is **20**.
**Why:** `new o1` performs a **shallow copy**. It copies the handle `in` from `o1` to `o2`, but it does not duplicate the `Inner` object. Therefore, both `o1.in` and `o2.in` point to the exact same `Inner` object in memory. Changing `o2.in.x` changes the shared object.

## ✅ Answer 3: Data Structures
An **Associative Array**.
**Why:** Associative arrays only allocate memory for elements that are actually written to. A standard array of 4GB size would cause the simulator to run out of memory immediately. Example: `int memory[int];`

## ✅ Answer 4: Polymorphism
The **base class method** gets executed.
**Why:** Without the `virtual` keyword, the simulator determines which method to call based on the *type of the handle* (which is the base class), not the *type of the object* it points to. To enable true polymorphism based on the object type, the method must be marked `virtual`.

## ✅ Answer 5: Concurrent Assertions
```systemverilog
property start_to_done;
  @(posedge clk) start |-> ##5 done;
endproperty
```
*(Using `|=>` followed by `##4` is also an acceptable answer).*