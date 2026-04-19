# Checkpoint 07 Solutions: SystemVerilog Foundations

### Question 1: OOP Polymorphism
You have a base class `Animal` and a derived class `Dog`. `Animal` has a **non-virtual** function `speak()`, which is overridden in `Dog`.
```systemverilog
Animal a;
Dog d = new();
a = d;
a.speak();
```
Whose `speak()` method is called: `Animal`'s or `Dog`'s? Why?

**Correct Answer:**
`Animal`'s `speak()` method is called.
Because the method is **non-virtual**, the simulator looks at the type of the *handle* (`Animal`), rather than the type of the *object* it points to (`Dog`). If `speak()` were declared as `virtual`, it would correctly call `Dog`'s method.

---

### Question 2: Data Structures
You are building a UVM Scoreboard. You need to store transactions as they come in from the monitor, and pop them out when checking them. Which data structure is best for this, and what two methods would you use to add/remove elements?

**Correct Answer:**
A **Queue** is the best data structure for this (like a FIFO).
You would use `push_back()` to add transactions as they arrive, and `pop_front()` to extract them for checking.

---

### Question 3: Deep vs Shallow Copy
Why must we avoid assigning object handles directly (e.g., `packet2 = packet1`) inside a UVM monitor before passing it to the scoreboard? What happens if you do?

**Correct Answer:**
Assigning handles directly just creates two pointers to the exact same object in memory. In a monitor, if you pass the handle to a scoreboard, and then the monitor overwrites that same object's variables with the *next* transaction from the bus, the scoreboard will see the new values!
You must deep copy (or `clone()`) the object so the scoreboard gets its own independent copy.

---

### Question 4: Assertions
Explain the difference between these two concurrent assertion implications: `|->` and `|=>`.

**Correct Answer:**
- `|->` (Overlapping Implication): The condition on the right side must be true in the **same clock cycle** that the left side became true.
- `|=>` (Non-overlapping Implication): The condition on the right side must be true in the **next clock cycle** after the left side became true. `req |=> ack` is equivalent to `req |-> ##1 ack`.
