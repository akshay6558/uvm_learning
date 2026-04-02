# Checkpoint 7 Solutions: SystemVerilog OOP & Data Structures

## Q1: Handles vs. Objects
Explain the difference between a class *handle* and a class *object* in SystemVerilog. What is the default value of a class handle before `new()` is called?

**Solution:**
A class *object* is the actual block of memory that holds the variables and methods defined by the class blueprint. A class *handle* is like a pointer; it is a variable that stores the memory address of an object. Before `new()` is called to allocate the object, the handle does not point to anything. Its default value is `null`.

## Q2: Shallow vs. Deep Copy
Imagine you have a class `Packet` that contains a handle to another class `Header`.
If you perform a shallow copy of a `Packet` object (`Packet p2 = new p1;`), what happens to the `Header` object? How does this differ from a deep copy?

**Solution:**
In a shallow copy, only the properties of the `Packet` class are copied. For the `Header` handle, only the handle itself (the address) is copied, not the underlying `Header` object. This means both `p1` and `p2` will point to the *exact same* `Header` object in memory. Modifying the header via `p1` will affect `p2`.

In a deep copy, a completely new `Header` object is instantiated and the contents of the original header are copied into it. `p1` and `p2` would have independent `Header` objects.

## Q3: Dynamic Arrays
Write the SystemVerilog syntax to:
1. Declare a dynamic array of bytes named `payload`.
2. Allocate the array to have a size of 64.
3. Later in the code, resize the array to 128 while keeping the original 64 bytes intact.

**Solution:**
```systemverilog
// 1. Declare
byte payload[];

// 2. Allocate
payload = new[64];

// 3. Resize keeping old data
payload = new[128](payload);
```

## Q4: Queues
You have a queue declared as `int data_q[$];` containing values `{10, 20, 30}` (where 10 is at the front, index 0).
What will the queue contain after the following operations execute in order?
```systemverilog
data_q.push_back(40);
data_q.push_front(5);
data_q.pop_back();
```

**Solution:**
- Initial: `{10, 20, 30}`
- After `push_back(40)`: `{10, 20, 30, 40}`
- After `push_front(5)`: `{5, 10, 20, 30, 40}`
- After `pop_back()` (removes 40): `{5, 10, 20, 30}`

Final contents: `{5, 10, 20, 30}`

## Q5: Associative Arrays
Why are associative arrays often used for modeling memory in testbenches instead of static or dynamic arrays?

**Solution:**
Associative arrays are used to model *sparse* memory. In a modern SoC, the address space might be 32-bit (4GB) or 64-bit. Allocating a static or dynamic array for the entire address space would consume too much host memory and crash the simulator. Associative arrays only allocate memory when an entry is written to a specific address, making them highly memory-efficient for simulating large address spaces where only a few addresses are actually accessed.
