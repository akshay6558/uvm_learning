# Checkpoint 08: Scoreboards

*Test your knowledge of UVM Scoreboards. Answer the questions below, then check your answers in `checkpoint_08_SOLUTIONS.md`.*

---

### Question 1: Scoreboard Duties
What are the primary responsibilities of a UVM scoreboard?

**Your Answer:**
[Write your answer here]

---

### Question 2: Predictor vs Comparator
In a scoreboard, what is the difference between the **Predictor** model and the **Comparator** logic?

**Your Answer:**
[Write your answer here]

---

### Question 3: Data Storage
Why do scoreboards typically require internal data storage (like SystemVerilog queues or FIFOs)?

**Your Answer:**
[Write your answer here]

---

### Question 4: In-Order vs Out-Of-Order Checking
If an AXI protocol allows out-of-order responses based on transaction IDs (`AWID` / `RID`), can you use a simple SystemVerilog queue (`[$]`) to store expected transactions? Why or why not? What alternative data structure should you use?

**Your Answer:**
[Write your answer here]

---

### Question 5: Code Implementation (Scoreboard Predictor Queue)
Write the SystemVerilog code to define a queue named `expected_queue` that stores transactions of type `axi_item`. Then write a `write_input(axi_item tr)` function that calculates a simple expected result (`exp_tr.data = tr.data + 1;`) and pushes it onto the queue.

**Your Answer:**
```systemverilog
// Write your code here
```
