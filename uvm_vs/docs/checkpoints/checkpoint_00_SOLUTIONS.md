# Checkpoint 00: SystemVerilog Fundamentals - SOLUTIONS

## Q1: OOP Basics
What is the difference between a class handle and a class object? What does a handle point to immediately after declaration (before calling `new()`)?

**Solution:**
A class object is the actual chunk of memory containing the variables and methods defined by the class blueprint. A class handle is a pointer that stores the address of that object. Immediately after declaration, before `new()` is called, the handle points to `null`.


## Q2: Polymorphism
You have a base class handle pointing to a derived class object. You call a method `print()` that exists in both classes.
If `print()` is NOT declared as virtual, which method runs?
If `print()` IS declared as virtual, which method runs?

**Solution:**
- If NOT virtual: The system looks at the **type of the handle**, so the base class `print()` runs.
- If virtual: The system looks at the **type of the object**, so the derived class `print()` runs. (This is polymorphism!)


## Q3: Copy vs Clone
Explain the difference between a Shallow Copy, a Deep Copy, and a Clone.

**Solution:**
- **Shallow Copy (`tr2 = new tr1;`):** Copies top-level properties. If there are nested objects, only their handles are copied, meaning both the original and the copy point to the exact same nested object.
- **Deep Copy:** Recursively copies all nested objects by allocating new memory for each, ensuring the original and copy are entirely independent. Requires a custom `copy()` method.
- **Clone:** A two-step UVM methodology pattern where you first allocate a new object of the same type, and then execute a Deep Copy into it.


## Q4: Assertions
What is the difference between an overlapped implication operator (`|->`) and a non-overlapped implication operator (`|=>`) in SVA?

**Solution:**
- **`|->` (Overlapped):** Evaluates the consequent on the **same** clock cycle that the antecedent becomes true.
- **`|=>` (Non-overlapped):** Evaluates the consequent on the **next** clock cycle after the antecedent becomes true.


## Q5: Functional Coverage
Why do we need Functional Coverage when we already have Code Coverage (line/branch/toggle)?

**Solution:**
Code Coverage only tells you if lines of code were executed; it does not tell you if the design behaved correctly according to the specification. Functional Coverage ensures that specific features, corner cases, and protocol combinations (defined by the user) have been explicitly verified during simulation.
