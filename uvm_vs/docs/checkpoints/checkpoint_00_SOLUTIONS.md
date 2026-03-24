# Checkpoint 00: SystemVerilog Foundation - SOLUTIONS

Here are the answers to the Checkpoint 00 questions. Use this to review and reinforce your understanding.

## Answers

### OOP Basics
**1. What is the difference between a class and an object?**
A class is a blueprint or template that defines properties (variables) and methods (functions/tasks). An object is an instance of a class, created in memory using the `new()` constructor.

**2. Why is the `virtual` keyword important in object-oriented programming, especially in the context of methodologies like UVM? Give an example.**
The `virtual` keyword enables polymorphism. It ensures that when a method is called via a base class handle, the overridden method in the derived class (the actual object type) is executed instead of the base class method. In UVM, a generic driver (base) can call the `print()` method on a transaction handle, and because it's virtual, the specific `axi_transaction`'s `print()` method executes.

### Data Structures
**3. You need to model a large, sparse memory where only a few addresses will actually be written to. Which SystemVerilog data structure is the best choice and why?**
An associative array is the best choice. It allocates memory only when an element is written to, mapping a key (like an address) to a value (like data). Using a dynamic or static array for a huge, mostly empty address space would consume too much memory.

**4. What is the primary advantage of a queue over a dynamic array?**
Queues provide efficient methods to add and remove elements from both the front and back (`push_front`, `push_back`, `pop_front`, `pop_back`). Dynamic arrays can be resized, but inserting/removing elements efficiently requires more manual memory management. Queues are ideal for FIFOs and pipelines.

### Copying and Cloning
**5. Explain the difference between a shallow copy and a deep copy.**
A shallow copy creates a new object and copies all properties. However, if the object contains handles to *other* objects, only the handles are copied, meaning both the original and the new object point to the same nested object. A deep copy recursively copies all nested objects, creating a completely independent duplicate.

**6. What happens if you use the assignment operator (`=`) to assign one class handle to another? Does it duplicate the object?**
No, it does not duplicate the object. It simply copies the handle. Both handles now point to the exact same object in memory. Changes made through one handle will affect the other.

### SystemVerilog Assertions
**7. What is the difference between an immediate assertion and a concurrent assertion?**
Immediate assertions evaluate at the moment they are executed, like a standard `if` statement, without depending on a clock. Concurrent assertions evaluate over time, usually across multiple clock cycles, to verify sequences and temporal relationships in hardware protocols.

**8. Explain what the implication operator `|=>` does in a concurrent assertion. How does it differ from `|->`?**
The `|=>` operator is the non-overlapping implication. It means "if the left side is true, check that the right side is true in the *next* clock cycle." The `|->` operator is overlapping, meaning it checks the right side in the *same* clock cycle that the left side becomes true.

### Functional Coverage
**9. In a functional coverage model, what is the difference between a coverpoint and a bin?**
A coverpoint defines a specific variable or expression you want to track. A bin represents specific values or ranges of that variable that you want to count when they occur. A coverpoint contains one or more bins.

**10. If a covergroup does not have a sampling event defined in its declaration (e.g., `@(posedge clk)`), how do you collect coverage data?**
You must manually collect data by calling the built-in `.sample()` method on the instantiated covergroup object whenever the relevant variables are updated or a transaction is complete.