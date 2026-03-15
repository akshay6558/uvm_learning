# Checkpoint 08: Functional Coverage

**Instructions:** Answer the following questions based on your understanding of UVM functional coverage.

---

### Question 1: Code vs Functional Coverage
What is the primary difference between **Code Coverage** and **Functional Coverage** in verification?

**Your Answer:**
[Type your answer here]

---

### Question 2: Covergroup Triggering
In a typical UVM subscriber or monitor, how and when is a `covergroup` updated to reflect a new transaction?

**Your Answer:**
[Type your answer here]

---

### Question 3: Writing Bins
Write a simple `coverpoint` definition for an `addr` variable (assuming a 32-bit address) that defines three bins:
1. `low` containing values from 0 to 1023.
2. `mid` containing values from 1024 to 2047.
3. `high` containing all other possible address values.

**Your Answer:**
[Type your answer here]

---

### Question 4: Cross Coverage Use Case
In an AXI transaction, you have a `burst_type` signal (FIXED, INCR, WRAP) and a `write_enable` signal (READ, WRITE). Why might you want to define a `cross` between these two coverpoints instead of just checking them individually?

**Your Answer:**
[Type your answer here]
