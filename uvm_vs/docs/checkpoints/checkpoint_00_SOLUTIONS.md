# Checkpoint 00: SystemVerilog Fundamentals - SOLUTIONS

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

**Solution:**
It will print `p1.addr = 20`.
*Reasoning:* `p2 = p1` is an assignment of handles. Both `p1` and `p2` point to the exact same object in memory. Changing the property through `p2` changes the underlying object, so `p1` sees the change.

## Question 2: Data Structures
You need to store the expected transactions coming out of a DUT to compare them later in a scoreboard. You need to easily add items to the back and remove them from the front. Which SystemVerilog data structure is the best fit for this?

**Solution:**
A **Queue**. Queues (`[$]`) are ideal for FIFOs and scoreboards because they provide built-in methods like `push_back()` and `pop_front()` and grow dynamically as needed.

## Question 3: Assertions Implication
What is the difference between overlapping implication (`|->`) and non-overlapping implication (`|=>`) in SystemVerilog Assertions?

**Solution:**
*   **Overlapping (`|->`):** Evaluates the consequent on the *same* clock cycle that the antecedent became true.
*   **Non-overlapping (`|=>`):** Evaluates the consequent on the *next* clock cycle after the antecedent became true. (Equivalent to `|-> ##1`).

## Question 4: Associative Arrays
Why would you use an associative array instead of a dynamic array when modeling a 4GB memory space?

**Solution:**
A dynamic array requires contiguous memory allocation for every single index. Allocating a 4GB dynamic array in simulation would consume massive amounts of host RAM and likely crash. An associative array only allocates memory for the specific addresses (keys) that are actually written to (sparse memory allocation), saving massive amounts of memory.
