# Phase 0 Checkpoint Solutions

### Question 1: OOP Handles
**Answer:** An object is the actual memory allocated in the simulator containing the properties and methods defined by a class. A handle is essentially a pointer to that memory location. When you assign `handle2 = handle1`, you do not create a new object. Both handles now point to the exact same object in memory. Modifying the object through `handle2` will reflect when accessed via `handle1`.

### Question 2: Polymorphism
**Answer:** The `Dog` class's `make_sound()` method is executed. Because the method is declared as `virtual` in the base class, SystemVerilog looks at the *type of the object* the handle is pointing to (which is a `Dog`), not the type of the handle itself (which is `Animal`). This is the core mechanism of polymorphism.

### Question 3: Queues vs Dynamic Arrays
**Answer:** Use a Queue when the size of the collection changes constantly and you need to frequently add or remove items from the ends (e.g., modeling FIFOs, or keeping a list of active transactions where new transactions are pushed to the back and completed ones are popped from the front). Use a Dynamic Array when you have a block of data whose size is determined at runtime but remains relatively static once allocated (e.g., the data payload of a specific network packet).

### Question 4: Copying Objects
**Answer:** A shallow copy only copies the *handles* of nested objects, not the objects themselves. This means the original object and the new copied object will share the exact same nested objects. If one object modifies the nested data, it unintentionally corrupts the data for the other object. The solution is to implement a deep copy (usually a custom `copy()` method) that explicitly creates `new` instances of all nested objects.

### Question 5: Coverage
**Answer:**
- An `assert property` (Assertion) checks that the design behaves correctly according to the specification. It flags an error if the design does something wrong.
- A `covergroup` (Functional Coverage) measures *what* scenarios have been tested. It doesn't check for correctness, but rather records that a specific event or data value occurred during the simulation.
- In the loop: Assertions ensure the test is valid (no failures), while Coverage tells you when you can stop testing (all features hit).
