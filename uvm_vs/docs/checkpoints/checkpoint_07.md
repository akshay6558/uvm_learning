# Phase 3 Checkpoint 07: SystemVerilog Basics & OOP

## Instructions
Answer the following questions based on the concepts learned in `02_sv_oops.md` and `03_sv_data_structures.md`. Provide your answers below each question.

---

### Question 1: Classes vs. Objects
Explain the difference between a class and an object in SystemVerilog. Why do we need the `new()` function?

**Your Answer:**
[Write your answer here]

---

### Question 2: Polymorphism
You have a base class `Transaction` with a function `display()`. A child class `ReadTransaction` overrides `display()`.
If you assign a `ReadTransaction` object to a `Transaction` handle, which `display()` method gets called when you invoke it via the handle? What specific keyword must be present in the base class for this to happen?

**Your Answer:**
[Write your answer here]

---

### Question 3: Copy vs. Clone
In UVM, why is a "Deep Copy" (clone) generally preferred over a "Shallow Copy" when duplicating sequence items (transactions)? What issue might arise if you use a shallow copy?

**Your Answer:**
[Write your answer here]

---

### Question 4: Data Structures Comparison
When would you choose to use an Associative Array over a Dynamic Array? Provide a specific hardware verification scenario where an Associative Array is clearly the better choice.

**Your Answer:**
[Write your answer here]

---

### Question 5: Queue Operations
Given a queue of bytes initialized as `byte q[$] = '{8'h11, 8'h22, 8'h33};`:
What are the exact values in the queue (in order) after executing the following operations?
```systemverilog
q.push_back(8'h44);
q.pop_front();
q.insert(1, 8'hAA);
```

**Your Answer:**
[Write your answer here]