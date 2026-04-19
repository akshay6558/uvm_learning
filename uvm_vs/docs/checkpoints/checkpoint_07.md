# Checkpoint 07: SystemVerilog Foundations

Test your knowledge on SystemVerilog OOP, Data Structures, Copy/Clone, and Assertions/Coverage.

### Question 1: OOP Polymorphism
You have a base class `Animal` and a derived class `Dog`. `Animal` has a **non-virtual** function `speak()`, which is overridden in `Dog`.
```systemverilog
Animal a;
Dog d = new();
a = d;
a.speak();
```
Whose `speak()` method is called: `Animal`'s or `Dog`'s? Why?

**Your Answer:**
[Write your answer here]

---

### Question 2: Data Structures
You are building a UVM Scoreboard. You need to store transactions as they come in from the monitor, and pop them out when checking them. Which data structure is best for this, and what two methods would you use to add/remove elements?

**Your Answer:**
[Write your answer here]

---

### Question 3: Deep vs Shallow Copy
Why must we avoid assigning object handles directly (e.g., `packet2 = packet1`) inside a UVM monitor before passing it to the scoreboard? What happens if you do?

**Your Answer:**
[Write your answer here]

---

### Question 4: Assertions
Explain the difference between these two concurrent assertion implications: `|->` and `|=>`.

**Your Answer:**
[Write your answer here]
