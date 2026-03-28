# Checkpoint 08 Solutions: SystemVerilog Copy/Clone, Assertions, Coverage

## Part 1: Copy & Clone

**Q1: What is the main difference between an assignment (`obj2 = obj1;`) and a shallow copy (`obj2 = new obj1;`)?**
> **Solution:** An assignment simply creates a second handle (pointer) to the *same* object in memory. A shallow copy creates a *new* object in memory and copies the values of all primitive properties from the original object into the new object.

**Q2: If an object contains a handle to another class object, what gets copied during a shallow copy?**
> **Solution:** Only the *handle* (the pointer) gets copied. As a result, both the original object and the new object will share the same nested object in memory. Modifying the nested object through one will affect the other.

**Q3: Does SystemVerilog provide a built-in deep copy operator? If not, how do you perform a deep copy?**
> **Solution:** No, SystemVerilog does not have a built-in deep copy operator. You must manually implement a `copy()` function within your class that creates a new object and recursively calls the `copy()` function on any nested objects to ensure all layers are duplicated.

## Part 2: Assertions

**Q4: Explain the difference between the implication operators `|->` and `|=>` in concurrent assertions.**
> **Solution:**
> *   `|->` (Overlapping): Checks the right side (consequent) on the *same* clock cycle that the left side (antecedent) occurs.
> *   `|=>` (Non-overlapping): Checks the right side (consequent) on the *next* clock cycle after the left side (antecedent) occurs. It is equivalent to `|-> ##1`.

**Q5: Write a concurrent assertion property that checks the following: "When `write_en` goes high, `ack` must go high exactly 2 clock cycles later." Assume a posedge clock `clk`.**
> **Solution:**
```systemverilog
property write_ack_prop;
  @(posedge clk) $rose(write_en) |-> ##2 $rose(ack);
endproperty

assert property (write_ack_prop);
```

## Part 3: Coverage

**Q6: What is the difference between code coverage and functional coverage?**
> **Solution:** Code coverage measures how much of the RTL code (lines, branches, conditions) was executed during simulation; it checks "what" was run. Functional coverage measures whether the testbench exercised the specific scenarios and intent outlined in the test plan (e.g., all transaction types, error injection); it checks "why" it was run.

**Q7: In a SystemVerilog covergroup, what is a `coverpoint` and what are `bins`?**
> **Solution:** A `coverpoint` defines a specific variable or expression that you want to track for coverage (e.g., the command type, the address range). `Bins` define the specific values or ranges of that coverpoint that you want to measure. For example, a command coverpoint might have bins for "READ", "WRITE", and "NOP".
