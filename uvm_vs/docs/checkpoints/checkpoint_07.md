# Checkpoint 07: SystemVerilog Fundamentals

Test your knowledge of the foundational SystemVerilog concepts covered in Phase 3. Answer the following questions.

## Q1: Inheritance & Polymorphism
What is the purpose of the `virtual` keyword when defining a method in a parent class, and how does it affect method overriding when accessed via a base class handle?

**Your Answer:**
[Write your answer here]

---

## Q2: Data Structures
You are tasked with storing the incoming timestamps of unpredictable, sparse transaction IDs (e.g., ID 5, ID 200, ID 99999).
Which SystemVerilog data structure (Dynamic Array, Queue, or Associative Array) is best suited for this, and why?

**Your Answer:**
[Write your answer here]

---

## Q3: Object Copying
Look at the following pseudo-code:
```systemverilog
Packet A = new();
A.header.id = 5;
Packet B = new A; // Shallow copy
B.header.id = 10;
```
What is the value of `A.header.id` after executing this code, and why?

**Your Answer:**
[Write your answer here]

---

## Q4: Assertions
What is the difference between the `|->` (overlapping) and `|=>` (non-overlapping) implication operators in concurrent assertions?

**Your Answer:**
[Write your answer here]

---

## Q5: Functional Coverage
Explain the difference between a `covergroup` and a `coverpoint`.

**Your Answer:**
[Write your answer here]
