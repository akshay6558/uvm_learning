# Checkpoint 07 Solutions: SV OOP & Data Structures

## Solutions:

1. **What is the difference between a class and an object?**
   - **Answer:** A class is a blueprint or template defining variables and methods. An object is an instance of a class created dynamically using the `new()` or `create()` method.

2. **If `Base b; Derived d;` and `b = d;`, what happens if you call `b.print()` where `print()` is a *non-virtual* method in both classes?**
   - **Answer:** Because `print()` is non-virtual, the compiler uses the type of the *handle* (`Base`). The `Base` class's `print()` method will be called.

3. **In the same scenario (`b = d;`), what happens if `print()` is a *virtual* method?**
   - **Answer:** Because `print()` is virtual, the compiler looks at the actual *object* being pointed to. Since the object is of type `Derived`, the `Derived` class's `print()` method will be called.

4. **When would you use a Queue (`[$]`) instead of a Dynamic Array (`[]`)?**
   - **Answer:** Use a queue when the size of the collection changes frequently or when you need FIFO/LIFO behavior (using `push_back`, `pop_front`, etc.). Dynamic arrays are better when you know the size upfront and it rarely changes, or when creating copies of blocks of data.

5. **Why is a Deep Copy necessary when copying objects that contain handles to other objects?**
   - **Answer:** A shallow copy (like `new p1`) only copies primitive data and handles. It does not copy the objects those handles point to. Modifying the nested object in the copy will also modify it in the original object. A deep copy ensures that all nested objects are recursively copied, creating entirely independent object structures.
