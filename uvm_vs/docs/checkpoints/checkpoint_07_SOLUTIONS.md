# Checkpoint 07: SystemVerilog Foundation & UVM Basics - SOLUTIONS

### Q1: OOP Basics
**Q: What is the difference between shallow copy and deep copy in SystemVerilog? Why is deep copy necessary for testbench transactions?**

**Answer:**
*   **Shallow Copy:** Copies the top-level properties. If the object contains handles to nested objects, only the handles are copied. Both the original and the copied object will point to the same nested object in memory.
*   **Deep Copy:** Recursively copies all properties and nested objects, ensuring the original and copy are entirely independent in memory.
*   **Why it's necessary:** In testbenches (like when sending transactions to a scoreboard), if you use a shallow copy or just pass handles, modifying the transaction later in the sequence will unintentionally modify the transaction stored in the scoreboard. Deep copying ensures the scoreboard holds an independent, historical record.

---

### Q2: Data Structures
**Q: If you are modeling a memory that has a 32-bit address space but you only plan to write to 10 specific addresses, which SystemVerilog data structure is the most efficient choice, and why?**

**Answer:**
An **Associative Array**. A 32-bit address space contains 4 billion addresses. Allocating a dynamic or fixed array for this would consume gigabytes of host memory. An associative array only allocates memory for the elements that are actually written to (in this case, just 10 elements), making it highly memory-efficient for sparse data.

---

### Q3: SVA
**Q: Write a concurrent assertion that checks: If signal `A` goes high, signal `B` must remain low for the next 2 clock cycles, and then go high on the 3rd cycle.**

**Answer:**
```systemverilog
property p_a_then_b;
  @(posedge clk) A |-> ##1 (!B) ##1 (!B) ##1 B;
  // Alternatively: A |-> ##[1:2] (!B) ##1 B;
endproperty
assert property(p_a_then_b);
```

---

### Q4: UVM Components
**Q: What is the primary difference between an Active Agent and a Passive Agent in UVM? What components do they each contain?**

**Answer:**
*   **Active Agent:** Actively drives stimulus to the DUT. It contains a Sequencer, a Driver, and a Monitor.
*   **Passive Agent:** Only observes the DUT without driving signals. It contains only a Monitor.

---

### Q5: Sequencers
**Q: Explain the difference between `m_sequencer` and `p_sequencer`. When would you need to use `p_sequencer`?**

**Answer:**
*   `m_sequencer`: A default handle inside every sequence of base type `uvm_sequencer_base`. It simply points to the sequencer running it.
*   `p_sequencer`: A type-cast handle specific to your custom sequencer class.
*   **When to use:** You need `p_sequencer` if your sequence needs to access custom variables, configuration objects, or interface handles that are stored specifically inside your derived sequencer class.
