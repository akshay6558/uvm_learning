# Checkpoint 08 Solutions: Functional Coverage

---

### Question 1: Code vs Functional Coverage
What is the primary difference between **Code Coverage** and **Functional Coverage** in verification?

**Solution:**
Code Coverage (line, toggle, condition/branch, FSM coverage) measures exactly what source code was executed during simulation; it is largely automated by simulation tools. Functional Coverage measures how well the specific features/behaviors of the Design Under Test (DUT) outlined in the test plan have been exercised; it requires manually written SystemVerilog covergroups based on design intent.

---

### Question 2: Covergroup Triggering
In a typical UVM subscriber or monitor, how and when is a `covergroup` updated to reflect a new transaction?

**Solution:**
A `covergroup` must be explicitly triggered to evaluate variables against defined bins. In a typical UVM subscriber, the newly received transaction object is copied to a class variable, and then the covergroup's built-in `.sample()` method is called (e.g., `my_cg.sample()`). This happens inside the `write(T t)` function each time a transaction is received from a monitor via an analysis export.

---

### Question 3: Writing Bins
Write a simple `coverpoint` definition for an `addr` variable (assuming a 32-bit address) that defines three bins:
1. `low` containing values from 0 to 1023.
2. `mid` containing values from 1024 to 2047.
3. `high` containing all other possible address values.

**Solution:**
```systemverilog
coverpoint addr {
  bins low  = {[0:1023]};
  bins mid  = {[1024:2047]};
  bins high = {[2048:32'hFFFF_FFFF]};
}
```

---

### Question 4: Cross Coverage Use Case
In an AXI transaction, you have a `burst_type` signal (FIXED, INCR, WRAP) and a `write_enable` signal (READ, WRITE). Why might you want to define a `cross` between these two coverpoints instead of just checking them individually?

**Solution:**
Defining a `cross` between `burst_type` and `write_enable` ensures that the simulation has actually tested all possible combinations of the two operations. For instance, testing `INCR` separately from `WRITE` doesn't necessarily mean an `INCR WRITE` was ever performed. A cross coverage guarantees the DUT has handled all types of reads AND all types of writes.
