# Checkpoint 08: Copy/Clone, Assertions, and Coverage

Test your understanding of Object Duplication, SVA, and Coverage by answering the following questions.

## Question 1
Look at the following code:
```systemverilog
Packet p1 = new();
Packet p2 = p1;
```
Did we copy the object? If p2 modifies a variable, will p1 see the change?

*Your Answer:*


## Question 2
Explain the difference between a shallow copy (`new p1`) and a deep copy. Why are deep copies usually required in UVM testbenches?

*Your Answer:*


## Question 3
What is the difference between the Overlapping Implication operator (`|->`) and the Non-Overlapping Implication operator (`|=>`) in concurrent assertions?

*Your Answer:*


## Question 4
In Functional Coverage, what is a `covergroup`, what is a `coverpoint`, and what is a `bin`? How do they relate to each other?

*Your Answer:*
