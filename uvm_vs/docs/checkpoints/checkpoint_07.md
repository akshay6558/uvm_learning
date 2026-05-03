# Checkpoint 07: SystemVerilog OOP & Data Structures

Test your understanding of Phase 0 SystemVerilog Foundation concepts.

## Questions

**Q1: What is the output of the following code? Why?**
```systemverilog
class Base;
  function void print(); $display("Base"); endfunction
endclass

class Ext extends Base;
  function void print(); $display("Ext"); endfunction
endclass

Base b;
Ext e = new();
initial begin
  b = e;
  b.print();
end
```
**Your Answer:**
[Write answer here]

**Q2: What keyword should be added to the `print()` function in Q1 to make it output "Ext"?**
**Your Answer:**
[Write answer here]

**Q3: Which data structure would you use to store a sparse memory block modeled with a 32-bit address space, and why?**
**Your Answer:**
[Write answer here]

**Q4: If `obj1` contains a handle to `payload_obj`, and you perform `obj2 = new obj1;`, what happens if you modify `obj2.payload_obj.data`? Does it affect `obj1`?**
**Your Answer:**
[Write answer here]
