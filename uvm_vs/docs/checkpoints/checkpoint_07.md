# Checkpoint 07: SystemVerilog OOPs and Data Structures

Test your understanding of SystemVerilog OOPs and Data Structures before moving to Assertions and Coverage.

## Question 1: Classes vs. Objects vs. Handles
Explain the difference between a class, an object, and a handle. If you declare `Transaction tr;`, what is `tr` currently pointing to?

**Your Answer:**
[Write your answer here]

## Question 2: Shallow Copy vs. Deep Copy
You have a class `Packet` that contains a handle to another class `Header`. You want to create a completely independent duplicate of a `Packet` object, including an independent `Header`. Which copy method (assignment, shallow, or deep) should you use, and why?

**Your Answer:**
[Write your answer here]

## Question 3: Polymorphism
In a UVM testbench, you have an array of handles of type `uvm_sequence_item` (the parent class). You populate this array with various child objects like `axi_write_req` and `axi_read_req`. When you call `item.print()` on an element in the array, how does SystemVerilog know whether to call the parent's `print()` or the child's `print()`?

**Your Answer:**
[Write your answer here]

## Question 4: Queues vs. Dynamic Arrays
When would you choose to use a Queue over a Dynamic Array in a SystemVerilog testbench? Give a specific example use case for a queue.

**Your Answer:**
[Write your answer here]

## Question 5: Associative Arrays
You are modeling a large 4GB memory where the testbench will only read and write to a few scattered addresses (e.g., `0x1000`, `0x8000_0000`, `0xFFFF_FFF0`). Which SystemVerilog data structure is best suited for modeling this memory to save host machine memory, and how would you declare it for 32-bit data and 32-bit addresses?

**Your Answer:**
[Write your answer here]
