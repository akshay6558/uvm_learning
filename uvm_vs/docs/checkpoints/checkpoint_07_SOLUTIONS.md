# Solutions: Checkpoint 07 - SystemVerilog OOP & Data Structures

---

### Question 1: Classes vs Objects vs Handles
Explain the difference between a class, an object, and a handle in SystemVerilog. Provide a brief analogy if it helps.

**Solution:**
- **Class:** A template or blueprint that defines the variables and methods. It doesn't take up space in memory until instantiated.
- **Object:** An instance of a class that is allocated in memory. It holds the actual data values.
- **Handle:** A pointer or reference to the object in memory. You use the handle to access the object's properties and methods.

*Analogy:* Think of a class as the architectural blueprints for a house, an object as the actual house built from those blueprints, and the handle as the address to find the house.

---

### Question 2: Polymorphism
You have a base class `Animal` with a non-virtual function `speak()` that prints "Animal noise", and a derived class `Dog` that overrides `speak()` to print "Woof".
If you assign a `Dog` object to an `Animal` handle and call `speak()`, what will be printed? Why? How would you change the code so it prints "Woof"?

**Solution:**
- **Output:** It will print "Animal noise".
- **Why:** Because the `speak()` function in the base class `Animal` is NOT virtual. The compiler binds the function call based on the type of the *handle* (Animal), not the type of the *object* it points to.
- **How to fix:** Add the `virtual` keyword to the `speak()` function definition in the base class `Animal`. `virtual function void speak();`. This enables run-time polymorphism.

---

### Question 3: Data Structures Selection
Which SystemVerilog data structure (Queue, Dynamic Array, or Associative Array) would be best suited for the following scenarios:
1.  Modeling a 4GB sparse memory map where only a few addresses are written.
2.  Storing a sequence of transactions arriving from a monitor before sending them to a scoreboard.
3.  Storing an Ethernet frame payload whose size is determined randomly at run-time but remains fixed after creation.

**Solution:**
1.  **Associative Array**: It only allocates memory when an entry is written, making it perfect for large sparse address spaces (e.g., `int mem[longint]`).
2.  **Queue**: Elements are constantly added (pushed) and removed (popped), and the size changes dynamically.
3.  **Dynamic Array**: The size is unknown at compile time, but once determined at runtime using `new[size]`, it doesn't need to change frequently.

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

**Solution:**
- **Output:** It will print `10`.
- **Why:** The line `obj2 = new obj1;` performs a *shallow copy*. It copies the top-level properties of `obj1` into `obj2`. However, for object handles like `in`, it only copies the *handle*, not the object it points to. Therefore, both `obj1.in` and `obj2.in` point to the exact same `Inner` object in memory. Modifying `obj2.in.val` also changes `obj1.in.val`. To avoid this, a custom `copy()` method (deep copy) is needed.
