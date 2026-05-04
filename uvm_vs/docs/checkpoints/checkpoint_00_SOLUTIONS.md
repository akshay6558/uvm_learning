# Solutions: Checkpoint 00: SystemVerilog Foundation

1. **OOP**: What is the difference between a class and an object?
   - **Answer**: A class is a blueprint or template defining variables and methods. An object is a specific, instantiated instance of that class in memory created using `new()`.

2. **Polymorphism**: Why is the `virtual` keyword important when declaring class methods in SystemVerilog?
   - **Answer**: The `virtual` keyword enables polymorphism. It tells the simulator to look at the *actual object type* being pointed to by the handle at runtime, rather than the type of the handle itself, ensuring the derived class's overridden method is called.

3. **Data Structures**: If you have a 32-bit address space but only plan to write to 10 specific random addresses during your test, should you use a dynamic array or an associative array to model this memory? Why?
   - **Answer**: An **associative array**. Allocating a dynamic array for a full 32-bit address space would consume too much memory (and likely crash). An associative array only allocates memory for the elements that are actually written to, making it ideal for sparse data structures.

4. **Copy vs Clone**: If object `A` contains a handle to object `B`, and you execute `C = new A;` (shallow copy), does modifying `C.B` affect `A.B`?
   - **Answer**: **Yes**. A shallow copy only copies the *handle* (pointer) of nested objects. Therefore, both `A` and `C` point to the exact same instance of object `B`.

5. **Assertions**: Explain the difference between the `|->` operator and the `|=>` operator in SystemVerilog assertions.
   - **Answer**:
     - `|->` is the **overlapping** implication operator. The consequent is evaluated in the *same clock cycle* that the antecedent becomes true.
     - `|=>` is the **non-overlapping** implication operator. The consequent is evaluated in the *next clock cycle* after the antecedent becomes true.
