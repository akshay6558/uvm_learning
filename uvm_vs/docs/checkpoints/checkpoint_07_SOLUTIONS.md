# Checkpoint 7: SystemVerilog Basics (SOLUTIONS)

## Task 1: Object-Oriented Programming

### Solutions:

1. **What is the difference between a shallow copy and a deep copy in SystemVerilog?**
   - **Answer:** A shallow copy copies the class's properties to a new object, but any internal class objects are *not* duplicated. Instead, the new object points to the *exact same* internal objects as the original. A deep copy, on the other hand, creates entirely new instances of all internal objects, ensuring the new object is completely independent of the original.

2. **In UVM, why is polymorphism heavily used (i.e., base class handles pointing to derived class objects)?**
   - **Answer:** UVM base classes (like `uvm_sequence_item`, `uvm_component`) don't know the exact types of the user-defined objects they handle. Polymorphism allows UVM to call standard methods (like `copy`, `print`, `randomize()`) on a base class handle, and the SystemVerilog simulator will automatically execute the user's overridden method in the derived class.

3. **What is the "Clone Pattern" and how does it relate to copying?**
   - **Answer:** The Clone Pattern combines creation and deep copying into a single step. Instead of manually instantiating an object and then calling a copy method (`p2 = new(); p2.copy(p1);`), the clone method does both (`p2 = p1.clone();`). It's essential in UVM for duplicating transaction items safely before modifying them.

---

## Task 2: Data Structures

### Solutions:

1. **When would you use a Queue instead of a Dynamic Array?**
   - **Answer:** Use a Queue when you frequently need to add or remove elements, especially from the front or back (like a FIFO buffer in a monitor or driver). Use a Dynamic Array when the size is set once (e.g., randomizing a packet payload) and you primarily need index-based access without changing the size.

2. **How does an Associative Array help when modeling a 32-bit address space memory?**
   - **Answer:** A 32-bit address space represents 4GB of memory. Allocating a 4GB array in simulation is inefficient and often impossible. Associative arrays are sparse; they only allocate memory when a specific address (the key) is written to. This allows you to model an enormous memory space using very little actual simulation memory.

3. **Write code to declare a Queue of integers, add the values 5 and 10 to it, and then remove and print the first value:**

```systemverilog
// Solution:
int my_queue[$];
int val;

my_queue.push_back(5);
my_queue.push_back(10);

val = my_queue.pop_front();
$display("Removed value: %0d", val);
```
