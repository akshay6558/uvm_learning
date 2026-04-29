# Phase 0 Checkpoint: SystemVerilog Foundation - SOLUTIONS

## Q1: OOP Basics
**Solution:**
A class is a blueprint or template that defines variables (properties) and tasks/functions (methods). An object is a specific, instantiated physical memory entity created from that blueprint using the `new()` constructor.

## Q2: Polymorphism
**Solution:**
The `virtual` keyword allows polymorphism. It tells the simulator to determine which method to execute at *runtime* based on the actual object type, rather than at *compile time* based on the handle type. Without `virtual`, a base class handle pointing to an extended class object would only execute base class methods.

## Q3: Data Structures
**Solution:**
An Associative Array is best (e.g., `logic [31:0] mem [int];`). It allocates memory dynamically only when a specific key (address) is written to, making it highly efficient for modeling large, sparse memory spaces where allocating a full array is impossible or wasteful.

## Q4: Copying
**Solution:**
A shallow copy copies top-level primitives, but copies handles by reference, meaning both the new and old object point to the same sub-objects. A deep copy recursively duplicates the top-level object and all sub-objects. Shallow copies are dangerous because modifying a sub-object in the copy unintentionally modifies the original object, leading to corrupted transaction data.

## Q5: Assertions
**Solution:**
```systemverilog
property p_A_to_B;
  @(posedge clk) A |-> ##2 B;
endproperty
```

## Q6: Coverage
**Solution:**
A coverpoint specifies a specific variable or expression you want to collect coverage on (e.g., tracking an `addr` variable). A bin defines the specific values, ranges, or transitions *within* that coverpoint that you want to track (e.g., tracking when `addr` is exactly `0x0` or in the range `0x10-0x20`).
