# Checkpoint 00: SystemVerilog Foundation

Test your understanding of the foundational SystemVerilog concepts required for UVM. Answer the questions below, then check your answers against the solutions file.

## Questions

### OOP Basics
1. What is the difference between a class and an object?
2. Why is the `virtual` keyword important in object-oriented programming, especially in the context of methodologies like UVM? Give an example.

### Data Structures
3. You need to model a large, sparse memory where only a few addresses will actually be written to. Which SystemVerilog data structure is the best choice and why?
4. What is the primary advantage of a queue over a dynamic array?

### Copying and Cloning
5. Explain the difference between a shallow copy and a deep copy.
6. What happens if you use the assignment operator (`=`) to assign one class handle to another? Does it duplicate the object?

### SystemVerilog Assertions
7. What is the difference between an immediate assertion and a concurrent assertion?
8. Explain what the implication operator `|=>` does in a concurrent assertion. How does it differ from `|->`?

### Functional Coverage
9. In a functional coverage model, what is the difference between a coverpoint and a bin?
10. If a covergroup does not have a sampling event defined in its declaration (e.g., `@(posedge clk)`), how do you collect coverage data?