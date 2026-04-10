# Checkpoint 07 Solutions: SystemVerilog Foundation

## Q1: OOP Basics
What is the purpose of the `virtual` keyword when defining a function inside a class? What happens if you assign a derived class object to a base class handle, and call a method that was NOT declared virtual in the base class?

**Answer:**
The `virtual` keyword enables polymorphism. It tells the compiler to determine which method to call based on the **object's actual type** at runtime, rather than the type of the handle pointing to it.
If a method is NOT declared virtual in the base class, the compiler looks at the handle type. So, if a base class handle points to a derived class object, calling the non-virtual method will execute the **base class's version** of the method, completely ignoring the derived class's override.

## Q2: Data Structures
You need to model an associative memory that is very sparse (e.g., 4GB address space, but only 10 addresses are ever used). Which SystemVerilog data structure is best suited for this and why?

**Answer:**
An **associative array** is best. Dynamic arrays or standard fixed arrays would attempt to allocate memory for all 4GB (which is impossible or highly inefficient). Associative arrays only allocate memory when an entry (key-value pair) is actually written to, making them perfect for sparse memory modeling.

## Q3: Copy vs Clone
Explain the difference between a shallow copy (using `new`) and a deep copy. Why is deep copying important when dealing with objects that contain handles to other objects?

**Answer:**
A **shallow copy** (`p2 = new p1`) copies all the properties of the object. However, if those properties are handles pointing to other objects, it only copies the pointer, meaning both the original and the new object now point to the exact same nested object.
A **deep copy** recursively copies all nested objects, allocating new memory for them. This is important so that modifications made to the copied object's internal properties do not inadvertently alter the original object's state.

## Q4: Assertions & Coverage
What is the difference between an immediate assertion and a concurrent assertion?

**Answer:**
- **Immediate Assertions:** Evaluated immediately when the code execution reaches them, similar to an `if` statement. They are non-temporal and evaluate a condition at that exact moment in time (usually inside `always_comb` or procedural blocks).
- **Concurrent Assertions:** Evaluated continuously over time across clock cycles. They are used to verify complex sequences of events and protocols over multiple cycles using the `property` keyword.
