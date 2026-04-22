# Solutions: Checkpoint 07

---

### Question 1: TLM Analysis Ports
**Question:** What is the primary difference between a `uvm_analysis_port` and a `uvm_analysis_imp`? Which component typically instantiates each?

**Answer:**
- **`uvm_analysis_port`**: This is the *broadcaster*. It calls the `write()` function. It doesn't care how many components are connected to it (0 to N). It is typically instantiated in a **Monitor**.
- **`uvm_analysis_imp`**: This is the *receiver*. It provides the implementation of the `write()` function. Only one component can own the `imp`. It is typically instantiated in a **Scoreboard** or **Subscriber**.

---

### Question 2: The `write()` Function
**Question:** When a monitor calls `ap.write(trans)`, what exactly happens in the scoreboard that is connected to it?

**Answer:**
When the monitor executes `ap.write(trans)`, it essentially triggers a direct function call to the `write()` function implemented inside the scoreboard. The `trans` object is passed as an argument to this function. This happens immediately (in zero simulation time) within the context of the monitor's thread.

---

### Question 3: Multi-Imp Scoreboards
**Question:** Why do we need macros like ``uvm_analysis_imp_decl` when building a scoreboard that receives transactions from multiple monitors?

**Answer:**
By default, an `uvm_analysis_imp` requires the receiving component to implement a function exactly named `write()`. If a scoreboard needs to connect to two different monitors (e.g., Master and Slave), it needs two `imp` ports. However, SystemVerilog does not allow function overloading (having two functions with the exact same name `write()` in the same class).
The ``uvm_analysis_imp_decl` macro generates a new, uniquely named `imp` class type that expects a specially named write function (like `write_master` or `write_slave`), solving the naming collision.

---

### Question 4: TLM FIFOs
**Question:** What role does `uvm_tlm_analysis_fifo` play in a scoreboard? Why not just process the transactions directly inside the `write()` function?

**Answer:**
The `write()` function is a `function` (executes in 0 time) and runs in the execution thread of the monitor.
We use a `uvm_tlm_analysis_fifo` for a few reasons:
1. **Timing decoupling**: We want the scoreboard's comparison logic to run in its own independent thread (the `run_phase` task), isolated from the monitor's timing.
2. **Buffering**: In many protocols, the expected transaction (from the master) arrives before the actual response transaction (from the slave). The FIFO stores the expected transaction until the actual transaction is ready to be compared.
3. **Task usage**: You cannot consume time or call blocking tasks (like `get()` or `#10`) inside a `write()` function.

---

### Question 5: Code Analysis
**Question:** Look at the following pseudo-code for a scoreboard's run_phase:
```systemverilog
task run_phase(uvm_phase phase);
  forever begin
    master_fifo.get(m_item);
    slave_fifo.get(s_item);
    // ... comparison logic ...
  end
endtask
```
If 5 transactions arrive from the master monitor, but only 3 arrive from the slave monitor, what will happen in this `run_phase`?

**Answer:**
The `get()` method is blocking.
1. It will successfully pull 3 pairs of items and compare them.
2. On the 4th iteration, it will successfully get the 4th item from `master_fifo`.
3. Then, it will call `slave_fifo.get(s_item)`. Since the slave FIFO is empty, the `get()` call will **block** (hang) indefinitely, waiting for an item that will never arrive. The comparison logic for the 4th and 5th items will never execute. This is a common issue in scoreboards and is usually handled by checking FIFO counts at the end of the simulation in the `check_phase()`.