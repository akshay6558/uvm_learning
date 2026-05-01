# Checkpoint 0: SystemVerilog Foundation

Test your knowledge on the core SystemVerilog concepts. Write your answers below each question, then compare with `checkpoint_00_sv_SOLUTIONS.md`.

## 1. Object-Oriented Programming
**Q1.1:** What is the difference between a class and an object?
**Your Answer:**

**Q1.2:** Explain the concept of polymorphism and what keyword is required in SystemVerilog to enable it for class methods.
**Your Answer:**


## 2. Data Structures
**Q2.1:** You are building a scoreboard that needs to store outstanding transactions until they are matched. Order matters. Which data structure should you use, and why?
**Your Answer:**

**Q2.2:** You are verifying a 4GB memory model. You only expect the test to write to a few hundred random addresses. Which data structure should you use to model this memory, and why?
**Your Answer:**


## 3. Copy and Clone
**Q3.1:** What is the primary danger of using a shallow copy (e.g., `packet p2 = new p1;`) when `p1` contains another class object inside it?
**Your Answer:**

**Q3.2:** What is the difference between `copy()` and `clone()` methods?
**Your Answer:**


## 4. Assertions (SVA)
**Q4.1:** What is the difference between the overlapping implication operator (`|->`) and the non-overlapping implication operator (`|=>`)?
**Your Answer:**

**Q4.2:** Write a concurrent assertion property that verifies: "If signal `A` is asserted, signal `B` must be asserted exactly 2 clock cycles later."
**Your Answer:**


## 5. Functional Coverage
**Q5.1:** Why do we need functional coverage when we already have code coverage tools checking if every line of RTL was executed?
**Your Answer:**

**Q5.2:** What is a `cross` coverage point? Give an example scenario where it would be useful.
**Your Answer:**