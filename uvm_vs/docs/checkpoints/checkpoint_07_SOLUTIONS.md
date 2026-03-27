# Checkpoint 07: SOLUTIONS - SystemVerilog OOP Basics

## ✅ Question Answers

### 1. What is the difference between a class and an object?
**Answer:** A **class** is a blueprint or template that defines properties and methods. An **object** is a concrete instance of that class created in memory using the `new()` constructor.

### 2. In SystemVerilog, what happens if you try to access a member variable of an object using a handle that hasn't been initialized with `new()`?
**Answer:** You will get a Null Pointer Exception (or Null Object Access error) during runtime simulation because the handle points to `null` (nowhere) instead of a valid memory location.

### 3. What is the primary purpose of declaring a method as `virtual` in a base class?
**Answer:** It enables polymorphism. When a method is virtual, SystemVerilog looks at the **type of the object** being pointed to (not the type of the handle) to determine which version of the method to execute. This allows base class handles to correctly execute derived class methods.

### 4. Why do we need to use `$cast` when assigning a base class handle to a derived class handle?
**Answer:** Because a base class handle *might* be pointing to a different type of derived object, or even just a base object. Assigning it directly to a derived handle is unsafe. `$cast` dynamically checks at runtime if the object actually is of the correct derived type before allowing the assignment.

### 5. Explain the difference between `local` and `protected` class members.
**Answer:**
- `local`: The member can only be accessed from within the exact class where it is defined. It is invisible to derived (child) classes.
- `protected`: The member can be accessed from within the class where it is defined AND from within any classes derived from it.

## ✅ Code Analysis Solutions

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

**Printed Output:** `"Bark!"`

**Explanation:** Even though `a_h` is a handle of type `Animal` (the base class), it is pointing to an object of type `Dog` in memory. Because the `speak()` method is declared as `virtual` in the base class, SystemVerilog uses polymorphism to execute the `speak()` method belonging to the object type (`Dog`), resulting in "Bark!".
