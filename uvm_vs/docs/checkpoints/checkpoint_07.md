# Checkpoint 07: SystemVerilog OOP & Data Structures

Test your knowledge on the foundational concepts covered in Phase 0. Write your answers below each question.

---

### Question 1: Classes vs Objects vs Handles
Explain the difference between a class, an object, and a handle in SystemVerilog. Provide a brief analogy if it helps.

**Your Answer:**
[Type your answer here]

---

### Question 2: Polymorphism
You have a base class `Animal` with a non-virtual function `speak()` that prints "Animal noise", and a derived class `Dog` that overrides `speak()` to print "Woof".
If you assign a `Dog` object to an `Animal` handle and call `speak()`, what will be printed? Why? How would you change the code so it prints "Woof"?

**Your Answer:**
[Type your answer here]

---

### Question 3: Data Structures Selection
Which SystemVerilog data structure (Queue, Dynamic Array, or Associative Array) would be best suited for the following scenarios:
1.  Modeling a 4GB sparse memory map where only a few addresses are written.
2.  Storing a sequence of transactions arriving from a monitor before sending them to a scoreboard.
3.  Storing an Ethernet frame payload whose size is determined randomly at run-time but remains fixed after creation.

**Your Answer:**
1.  [Answer]
2.  [Answer]
3.  [Answer]

---

### Question 4: Shallow Copying Pitfall
Look at the following code snippet. After execution, what will be the value printed? Explain why.

```systemverilog
class Inner; int val = 5; endclass
class Outer; Inner in; function new(); in = new(); endfunction endclass

Outer obj1, obj2;
initial begin
  obj1 = new();
  obj2 = new obj1; // Shallow copy
  obj2.in.val = 10;
  $display(obj1.in.val);
end
```

**Your Answer:**
[Type your answer here]
