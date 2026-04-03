# Checkpoint 08 Solutions: Scoreboard Design

---

### Question 1
What is the primary function of a `uvm_scoreboard`?

**Solution:**
The primary function of a scoreboard is to act as the checking mechanism. It receives expected transactions (usually from the input side), computes the expected output (acts as a reference model), receives actual transactions (from the DUT output), and compares them to report PASS or FAIL.

---

### Question 2
If your testbench needs to receive transactions from two different monitors into a single scoreboard, why must you use macros like `` `uvm_analysis_imp_decl(_expected) ``?

**Solution:**
A standard `uvm_analysis_imp` requires the receiving class to implement a function named exactly `write()`. If a scoreboard has two `uvm_analysis_imp` ports, it cannot define two functions both named `write()`. The decl macros create new, unique imp types that look for specifically named functions (e.g., `write_expected()` and `write_actual()`), solving the naming collision.

---

### Question 3
In a scenario where a DUT processes transactions strictly in the order they were received (FIFO behavior), which data structure is best suited for storing expected transactions in the scoreboard?

**Solution:**
A **Queue** (`[$]`). Expected data is pushed to the back (`push_back()`), and when actual data arrives, it is compared against the item popped from the front (`pop_front()`).

---

### Question 4
In an AXI system, a master might send Write Address A, then Write Address B, but the responses might come back as Response B, then Response A (out-of-order).
Which data structure should the scoreboard use to handle this, and what should be the key?

**Solution:**
An **Associative Array** (hash map).
The key should be a unique identifier for the transaction, such as the **Address** or the **AXI ID (AWID/ARID)**. This allows the scoreboard to look up the exact expected data regardless of the order in which responses arrive.
