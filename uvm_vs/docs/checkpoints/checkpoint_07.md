# Checkpoint 07: SystemVerilog OOP Basics

## Task: Demonstrate Understanding of OOP Concepts

### Instructions:
Answer the following questions based on the concepts covered in Phase 3 (OOP Basics).

### Questions to Answer:

1. **What is the difference between a class and an object?**
   - Answer:

2. **In SystemVerilog, what happens if you try to access a member variable of an object using a handle that hasn't been initialized with `new()`?**
   - Answer:

3. **What is the primary purpose of declaring a method as `virtual` in a base class?**
   - Answer:

4. **Why do we need to use `$cast` when assigning a base class handle to a derived class handle?**
   - Answer:

5. **Explain the difference between `local` and `protected` class members.**
   - Answer:

### Code Analysis:
Analyze the following code snippet and explain what will be printed and why.

```systemverilog
class Animal;
  virtual function void speak();
    $display("Animal Sound");
  endfunction
endclass

class Dog extends Animal;
  function void speak();
    $display("Bark!");
  endfunction
endclass

Animal a_h;
Dog d_h;

initial begin
  d_h = new();
  a_h = d_h;
  a_h.speak();
end
```

**Your Analysis:**
- Printed Output:
- Explanation:
