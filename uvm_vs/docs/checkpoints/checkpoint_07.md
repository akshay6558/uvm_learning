# Checkpoint 7: SystemVerilog OOP & Data Structures

Test your knowledge of the concepts covered in Phase 3.

## Q1: Handles vs. Objects
Explain the difference between a class *handle* and a class *object* in SystemVerilog. What is the default value of a class handle before `new()` is called?

*Your Answer:*


## Q2: Shallow vs. Deep Copy
Imagine you have a class `Packet` that contains a handle to another class `Header`.
If you perform a shallow copy of a `Packet` object (`Packet p2 = new p1;`), what happens to the `Header` object? How does this differ from a deep copy?

*Your Answer:*


## Q3: Dynamic Arrays
Write the SystemVerilog syntax to:
1. Declare a dynamic array of bytes named `payload`.
2. Allocate the array to have a size of 64.
3. Later in the code, resize the array to 128 while keeping the original 64 bytes intact.

*Your Answer:*


## Q4: Queues
You have a queue declared as `int data_q[$];` containing values `{10, 20, 30}` (where 10 is at the front, index 0).
What will the queue contain after the following operations execute in order?
```systemverilog
data_q.push_back(40);
data_q.push_front(5);
data_q.pop_back();
```

*Your Answer:*


## Q5: Associative Arrays
Why are associative arrays often used for modeling memory in testbenches instead of static or dynamic arrays?

*Your Answer:*
