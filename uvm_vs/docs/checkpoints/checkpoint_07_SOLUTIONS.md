# Checkpoint 07: SystemVerilog Fundamentals - SOLUTIONS

## Q1: Inheritance & Polymorphism
**Question:** What is the purpose of the `virtual` keyword when defining a method in a parent class, and how does it affect method overriding when accessed via a base class handle?

**Solution:** The `virtual` keyword enables polymorphism. When a method is marked as virtual in a base class, and you call it using a base class handle that actually points to a child class object, SystemVerilog looks up the object's actual type at runtime and executes the child class's overridden version of the method. Without `virtual`, it would execute the base class's version.

---

## Q2: Data Structures
**Question:** You are tasked with storing the incoming timestamps of unpredictable, sparse transaction IDs. Which data structure is best suited?

**Solution:** An **Associative Array**. Because the transaction IDs are sparse and unpredictable (5, 200, 99999), a dynamic array or queue would waste massive amounts of memory allocating space for all the unused indices in between. An associative array only allocates memory for the exact keys that are used.

---

## Q3: Object Copying
**Question:** Look at the following pseudo-code... What is the value of `A.header.id` after executing this code, and why?

**Solution:** The value of `A.header.id` is **10**. Because `new A` performs a **shallow copy**, it copies the handle (pointer) to the `header` object, not the object itself. Therefore, both `A` and `B` point to the exact same `header` object in memory. Modifying it via `B` modifies it for `A`.

---

## Q4: Assertions
**Question:** What is the difference between `|->` and `|=>`?

**Solution:**
- `|->` (Overlapping): Evaluates the right-hand side on the **exact same clock cycle** that the left-hand side becomes true.
- `|=>` (Non-overlapping): Evaluates the right-hand side on the **next clock cycle** after the left-hand side becomes true. It is equivalent to `|-> ##1`.

---

## Q5: Functional Coverage
**Question:** Explain the difference between a `covergroup` and a `coverpoint`.

**Solution:**
- A **`covergroup`** is the outer container block that defines a coverage model. It is instantiated like a class.
- A **`coverpoint`** is defined *inside* a covergroup and specifies a single specific variable or expression whose values you want to track (bin) and observe during simulation.
