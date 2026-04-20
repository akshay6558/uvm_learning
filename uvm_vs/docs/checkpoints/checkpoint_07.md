# Checkpoint 07: SystemVerilog Foundations

## Objective
Assess your understanding of advanced SystemVerilog concepts critical for UVM testbench development.

## Questions

### Q1: OOP Polymorphism
Explain what happens in the following code block. What method is executed, and why?

```systemverilog
class Base;
  virtual function void print(); $display("Base"); endfunction
endclass

class Derived extends Base;
  function void print(); $display("Derived"); endfunction
endclass

Base b;
Derived d;
initial begin
  d = new();
  b = d;
  b.print();
end
```

**Your Answer:**
[Write your answer here]

---

### Q2: Data Structures
You need to model a large, sparse memory where only a few addresses will actually be read or written during a test. Which SystemVerilog data structure is most appropriate, and why?

**Your Answer:**
[Write your answer here]

---

### Q3: Copy vs Clone
Why is it dangerous to simply assign one object handle to another (`obj_A = obj_B;`) when trying to create a copy of a transaction to send to a scoreboard? Explain the difference between this and a "deep copy".

**Your Answer:**
[Write your answer here]

---

### Q4: Assertions and Coverage
What is the difference between an immediate assertion and a concurrent assertion? Provide a brief example of where you would use each.

**Your Answer:**
[Write your answer here]
