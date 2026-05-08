# Checkpoint 07: SystemVerilog Foundation

Test your knowledge on SV basics before moving to UVM!
Write your answers below the questions.

## Question 1: OOP Handles vs Objects
Given the following code:
```systemverilog
class my_packet;
  int id;
endclass

my_packet p1, p2;
initial begin
  p1 = new();
  p1.id = 5;
  p2 = p1;
  p2.id = 10;
  $display(p1.id);
end
```
What will be printed and why?

**Your Answer:**
[Write answer here]

## Question 2: Copying
You have a packet class containing a header sub-object. You want to duplicate the packet. Should you use shallow copy (`p2 = new p1;`) or deep copy (`p2 = p1.clone();`)? Explain the difference in what happens to the header sub-object.

**Your Answer:**
[Write answer here]

## Question 3: Queues
Write the SV code to declare an integer queue, push the numbers 1 and 2 to the back of it, and then pop the first element.

**Your Answer:**
[Write code here]

## Question 4: Associative Arrays
Why would we use an associative array over a dynamic array when modeling a 4GB memory space where we only write to 10 random addresses?

**Your Answer:**
[Write answer here]
