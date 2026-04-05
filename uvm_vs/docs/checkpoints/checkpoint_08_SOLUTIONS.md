# Checkpoint 08: Copy/Clone, Assertions, and Coverage - SOLUTIONS

## Question 1
Look at the following code:
```systemverilog
Packet p1 = new();
Packet p2 = p1;
```
Did we copy the object? If p2 modifies a variable, will p1 see the change?

**Solution:**
No, we did not copy the object. We performed a **handle assignment**. `p1` and `p2` are now two pointers pointing to the exact same object in memory. Yes, if `p2` modifies a variable, `p1` will see the change because they share the same underlying data.

## Question 2
Explain the difference between a shallow copy (`new p1`) and a deep copy. Why are deep copies usually required in UVM testbenches?

**Solution:**
A **shallow copy** creates a new object and copies immediate variables, but if the object contains handles to *other* objects, only the handles are copied (resulting in shared nested objects). A **deep copy** creates a new object and recursively creates new instances of all nested objects.
Deep copies are required in UVM because transaction items (like `uvm_sequence_item`) often contain nested arrays or objects. If we don't deep copy them when sending them to scoreboards or monitors, later modifications to the original item by the sequence will corrupt the data in the scoreboard.

## Question 3
What is the difference between the Overlapping Implication operator (`|->`) and the Non-Overlapping Implication operator (`|=>`) in concurrent assertions?

**Solution:**
*   `|->` (Overlapping): The consequence (right side) is checked on the **same clock cycle** that the antecedent (left side) is true.
*   `|=>` (Non-Overlapping): The consequence is checked starting on the **next clock cycle** after the antecedent is true (equivalent to `|-> ##1`).

## Question 4
In Functional Coverage, what is a `covergroup`, what is a `coverpoint`, and what is a `bin`? How do they relate to each other?

**Solution:**
*   **Covergroup:** The overall container/wrapper that encapsulates the coverage model and defines when it should be sampled (e.g., `@(posedge clk)`).
*   **Coverpoint:** A specific variable or expression inside a covergroup that you want to measure (e.g., `addr`, `burst_type`).
*   **Bin:** A specific value or range of values within a coverpoint that increments when hit (e.g., `bins low = {[0:100]}`).
They relate hierarchically: A covergroup contains multiple coverpoints, and a coverpoint defines multiple bins to measure.
