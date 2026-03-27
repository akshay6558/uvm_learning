# Checkpoint 08: Copy/Clone & Data Structures

## Task: Demonstrate Understanding of Objects and Data Structures

### Instructions:
Answer the following questions based on the concepts covered in Phase 3 (Copy/Clone & Data Structures).

### Questions to Answer:

1. **What is the difference between a shallow copy and a deep copy?**
   - Answer:

2. **Why is shallow copying dangerous in UVM testbenches?**
   - Answer:

3. **What is the main difference between a Queue and a Dynamic Array?**
   - Answer:

4. **When would you choose to use an Associative Array over a Dynamic Array?**
   - Answer:

### Code Analysis:
Analyze the following code snippet and explain what will be printed and why.

```systemverilog
class Address;
  int id = 5;
endclass

class Packet;
  int data = 10;
  Address addr_h;
  function new();
    addr_h = new();
  endfunction
endclass

Packet p1, p2;

initial begin
  p1 = new();
  p2 = new p1;
  p2.addr_h.id = 99;
  $display("p1 id = %0d", p1.addr_h.id);
end
```

**Your Analysis:**
- Printed Output:
- Explanation:
