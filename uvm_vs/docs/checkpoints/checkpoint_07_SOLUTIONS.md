# Checkpoint 07 Solutions: SystemVerilog OOP

1.  **What is the difference between a class and an object?**
    - **Answer:** A class is a blueprint or template that defines properties and methods. An object is a specific instance of that class allocated in memory during runtime.

2.  **Explain what the `virtual` keyword does when applied to a class method.**
    - **Answer:** It enables polymorphism. It tells the simulator to determine which method to execute at *runtime* based on the actual object type in memory, rather than at compile time based on the handle type.

3.  **Why is deep copying necessary for UVM scoreboards? What goes wrong if you use a shallow copy?**
    - **Answer:** Scoreboards store transactions for later comparison. If you shallow copy a transaction that contains nested objects (like dynamic arrays of data), the scoreboard just stores a handle to the original array. When the driver/monitor reuses that transaction object for the next transfer, it will overwrite the data the scoreboard is pointing to, corrupting the scoreboard's expected values. Deep copying ensures the scoreboard has a completely independent snapshot.

4.  **If `Class B` extends `Class A`, can a handle of type `Class A` point to an object of type `Class B`? Can a handle of type `Class B` point to an object of type `Class A`?**
    - **Answer:** A parent handle (`Class A`) CAN point to a child object (`Class B`). This is standard polymorphism. However, a child handle (`Class B`) CANNOT safely point to a parent object (`Class A`) because the parent object lacks the extended properties the child handle expects. Doing so requires a dynamic cast (`$cast`).
