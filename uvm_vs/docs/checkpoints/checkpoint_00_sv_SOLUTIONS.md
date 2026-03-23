# Checkpoint 0: SystemVerilog Fundamentals (SOLUTIONS)

## Instructions
Answer the following questions to test your understanding of SV basics. Review the concept documentation in `docs/concepts/00_sv_*.md` if you get stuck.

### Q1: Object-Oriented Programming
What is the difference between a class and an object? Why is polymorphism useful in verification testbenches?

**Solution:**
> A class is a blueprint or template defining properties and methods, while an object is a dynamic instance of that class residing in memory. Polymorphism allows base class handles to point to derived class objects and execute overridden virtual methods. This is essential for reusable verification IP because components (like drivers or scoreboards) can be written to handle generic `uvm_sequence_item` types, while the actual test generates and sends specific derived types (e.g., `axi_write_item`).

### Q2: Data Structures
If you are modeling a large system memory (e.g., 4GB address space) inside your testbench, which SystemVerilog data structure should you use and why?

**Solution:**
> You should use an associative array (`int memory[int];` or similar). A dynamic array or queue would attempt to allocate 4GB of contiguous memory upfront, crashing the simulator. Associative arrays allocate memory sparsely, meaning memory is only used when a specific address (key) is written to.

### Q3: Copy vs. Clone
Explain the difference between shallow copy and deep copy. When copying a sequence item that contains a dynamic array payload to put into a scoreboard, which method must you use?

**Solution:**
> A shallow copy duplicates the top-level properties of an object but shares references to any nested inner objects (like handles or dynamic arrays). A deep copy recursively creates new instances of all nested objects. When putting a sequence item with a payload into a scoreboard, you MUST use a deep copy (or `clone()`, which uses deep copy). If you use shallow copy, the monitor will overwrite the shared payload memory when the next transaction arrives on the bus.

### Q4: Assertions and Coverage
What is the primary difference between code coverage and functional coverage? Provide an example of what functional coverage might track in an AXI Write sequence.

**Solution:**
> Code coverage measures structural execution (lines, branches, states executed in the RTL). Functional coverage measures the intent of the verification plan (were specific features or scenarios tested?). An example for AXI Write functional coverage would be tracking the combination of burst types (INCR, WRAP) with unaligned starting addresses, or ensuring back-to-back writes to the same slave occurred.
