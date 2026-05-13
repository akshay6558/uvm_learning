# Checkpoint 00: SystemVerilog Fundamentals

Answer the following questions to test your understanding of SystemVerilog OOP and Data Structures.

## Question 1: Copying Objects
Given the following code snippet:
```systemverilog
class Packet;
  int addr;
endclass

Packet p1, p2;
initial begin
  p1 = new();
  p1.addr = 10;
  p2 = p1;
  p2.addr = 20;
  $display("p1.addr = %0d", p1.addr);
end
```
What will the `$display` statement print? Why?
**Your Answer:**
[Write your answer here]


## Question 2: Data Structures
You need to store the expected transactions coming out of a DUT to compare them later in a scoreboard. You need to easily add items to the back and remove them from the front. Which SystemVerilog data structure is the best fit for this?
**Your Answer:**
[Write your answer here]


## Question 3: Assertions Implication
What is the difference between overlapping implication (`|->`) and non-overlapping implication (`|=>`) in SystemVerilog Assertions?
**Your Answer:**
[Write your answer here]


## Question 4: Associative Arrays
Why would you use an associative array instead of a dynamic array when modeling a 4GB memory space?
**Your Answer:**
[Write your answer here]
