# Checkpoint 07: SystemVerilog OOPs and Data Structures - Solutions

## Question 1: Classes vs. Objects vs. Handles
Explain the difference between a class, an object, and a handle. If you declare `Transaction tr;`, what is `tr` currently pointing to?

**Solution:**
- **Class:** A template or blueprint that defines the properties and methods. It doesn't consume memory for data until instantiated.
- **Object:** An instance of a class that resides in dynamically allocated memory. It contains actual data based on the blueprint.
- **Handle:** A pointer (reference) that points to the location of the object in memory.
- If you declare `Transaction tr;`, `tr` is a handle pointing to `null` because no object has been created (memory has not been allocated using `new()`).

## Question 2: Shallow Copy vs. Deep Copy
You have a class `Packet` that contains a handle to another class `Header`. You want to create a completely independent duplicate of a `Packet` object, including an independent `Header`. Which copy method (assignment, shallow, or deep) should you use, and why?

**Solution:**
You should use a **deep copy**.
- **Assignment:** Simply points another handle to the same object.
- **Shallow copy (`new original_obj`):** Copies the `Packet` properties but only copies the *handle* to the `Header`, meaning both the original and new `Packet` objects would point to the exact same `Header` object in memory. Modifying one header would modify both.
- **Deep copy (custom `copy()` method):** Creates a new `Packet` object AND a completely new `Header` object, copying the contents, making them fully independent.

## Question 3: Polymorphism
In a UVM testbench, you have an array of handles of type `uvm_sequence_item` (the parent class). You populate this array with various child objects like `axi_write_req` and `axi_read_req`. When you call `item.print()` on an element in the array, how does SystemVerilog know whether to call the parent's `print()` or the child's `print()`?

**Solution:**
Because of **Polymorphism**. In the parent class (`uvm_sequence_item`), the `print()` method is declared as `virtual`. When a virtual method is called through a parent handle, SystemVerilog looks at the actual *object type* that the handle is currently pointing to at runtime. If the handle points to an `axi_write_req` object, the overridden `print()` method inside `axi_write_req` is executed.

## Question 4: Queues vs. Dynamic Arrays
When would you choose to use a Queue over a Dynamic Array in a SystemVerilog testbench? Give a specific example use case for a queue.

**Solution:**
You should choose a **Queue** when the size of the collection changes frequently or when you need to easily add or remove elements from the front, back, or middle. A Dynamic Array is better when the size is set once (or infrequently) and you need fast indexed access.
**Example Use Case for a Queue:** A Scoreboard or FIFO model where transactions arrive and are `push_back()` onto the queue, and are later verified and removed using `pop_front()`.

## Question 5: Associative Arrays
You are modeling a large 4GB memory where the testbench will only read and write to a few scattered addresses (e.g., `0x1000`, `0x8000_0000`, `0xFFFF_FFF0`). Which SystemVerilog data structure is best suited for modeling this memory to save host machine memory, and how would you declare it for 32-bit data and 32-bit addresses?

**Solution:**
An **Associative Array** is best because it is sparsely allocated. It only uses host machine memory for addresses that have actually been written to, mapping the address key to the data value.
**Declaration:**
```systemverilog
bit [31:0] mem_model [bit[31:0]];
// or
bit [31:0] mem_model [int unsigned];
```
