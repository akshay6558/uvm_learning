# SOLUTIONS: Checkpoint 00

## Part 1: OOP & Data Structures

1.  **What is the difference between a class and an object?**
    - **Answer:** A class is a blueprint or template that defines properties and methods. An object is a specific, instantiated physical entity in memory created from that blueprint using the `new()` function.

2.  **Why do we need virtual methods in SystemVerilog base classes?**
    - **Answer:** Virtual methods enable polymorphism. If a base class method is virtual, calling it through a base class handle will dynamically execute the overridden method in the derived class (if the handle actually points to a derived class object). Without `virtual`, the compiler statically binds the method call to the base class version.

3.  **If you are modeling a large 4GB memory where you will only read/write to a few scattered addresses, which SV data structure should you use and why?**
    - **Answer:** An **associative array** (e.g., `bit [31:0] mem [bit [31:0]];`). It only allocates memory when an entry is written, making it highly memory-efficient for sparse, scattered address accesses. A dynamic array or queue would require allocating the full contiguous space or managing complex indexes.

## Part 2: Copying & Coverage

4.  **If `obj_b = new obj_a;` is executed, and `obj_a` contains a handle to a payload object, does `obj_b` get its own independent payload object? Explain.**
    - **Answer:** No. The syntax `new <obj>` performs a **shallow copy**. It copies the properties, but for handles, it only copies the pointer, not the underlying object. Both `obj_a` and `obj_b` will point to the exact same payload object in memory. Modifying the payload via `obj_b` will affect `obj_a`.

5.  **What is the difference between Code Coverage and Functional Coverage?**
    - **Answer:** **Code Coverage** is automatically extracted by the simulator and measures which lines of RTL code were executed (e.g., line, toggle, branch). **Functional Coverage** is user-defined using covergroups and measures whether specific design *features* or test scenarios (e.g., specific transaction combinations) were actually generated and verified by the testbench.

6.  **In SystemVerilog Assertions, what is the difference between the `|->` operator and the `|=>` operator?**
    - **Answer:**
      - `|->` is the **overlapping** implication operator. If the antecedent is true, the consequent is checked on the *same* clock cycle.
      - `|=>` is the **non-overlapping** implication operator. If the antecedent is true, the consequent is checked on the *next* clock cycle.
