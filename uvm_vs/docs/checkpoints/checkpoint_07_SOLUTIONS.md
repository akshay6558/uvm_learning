# Checkpoint 07: OOP and Data Structures - SOLUTIONS

## Question 1
Explain the difference between a class and an object.

**Solution:**
A **class** is a static blueprint or template that defines variables (properties) and functions/tasks (methods). An **object** is a dynamic, specific instance of that class allocated in memory during runtime using the `new()` constructor.

## Question 2
What is the purpose of the `virtual` keyword when declaring a function in a SystemVerilog class? How does it relate to polymorphism?

**Solution:**
The `virtual` keyword tells the simulator to determine which version of the method to call at *runtime* based on the actual object type, rather than at *compile-time* based on the handle type. This is the mechanism that enables **polymorphism**—allowing a parent class handle to point to a child class object and correctly execute the child class's overridden methods.

## Question 3
You need to store a sequence of randomly generated packet objects. You will frequently add new packets to the back of the list and remove packets from the front to process them. Which SystemVerilog data structure is best suited for this, and why?

**Solution:**
A **Queue** (`[$]`) is the best data structure. Queues are specifically optimized for FIFO (First-In, First-Out) operations using methods like `push_back()` and `pop_front()`, making them perfect for handling sequences of items.

## Question 4
You need to model a 4GB memory space, but your test will only ever read/write to about 100 specific addresses scattered randomly throughout that space. Which SystemVerilog data structure should you use, and why?

**Solution:**
An **Associative Array** (e.g., `logic [31:0] memory[longint];`) should be used. It allocates memory only for the specific elements (keys) that are actually accessed, preventing the simulation from running out of memory trying to allocate a continuous 4GB block (which a dynamic or packed array would attempt to do).
