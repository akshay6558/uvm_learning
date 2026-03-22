# Checkpoint 07 SOLUTIONS: SystemVerilog & UVM Basics

**Phase:** Phase 0 (SV & UVM Basics)
**Topic:** OOP, Data Structures, Copying, Coverage, UVM Config & Components

---

## Part 1: SystemVerilog Basics

### Q1: OOP Concepts
Explain the difference between Inheritance and Polymorphism. Give a brief example of how Polymorphism is used in UVM (think `uvm_component` or `uvm_sequence`).

**Solution:**
- **Inheritance:** The mechanism of creating a new class (child) from an existing class (parent), acquiring its properties and methods.
- **Polymorphism:** The ability of a parent class handle to point to a child class object, and dynamically call the correct overridden method of that child class at runtime.
- **UVM Example:** UVM uses Polymorphism heavily. The `run_phase(uvm_phase phase)` method in `uvm_component` is virtual. A parent handle `uvm_component c` can point to `my_driver`. When UVM calls `c.run_phase()`, it dynamically calls the specific `run_phase` inside `my_driver`.

### Q2: Deep vs. Shallow Copy
Look at the following pseudo-code:
```systemverilog
class B; int val; endclass
class A; B b_inst; endclass
A a1 = new(); A a2;
```
If you perform `a2 = new a1;` and then change `a2.b_inst.val`, what happens to `a1.b_inst.val`? Why? How do you fix it to make them independent?

**Solution:**
- **What happens:** `a1.b_inst.val` also changes.
- **Why:** `a2 = new a1;` is a **Shallow Copy**. It copies the `val` inside `A`, but only copies the *handle* `b_inst`. Both `a1` and `a2` now point to the exact same `b_inst` object in memory.
- **How to fix:** Implement a `copy()` method in `A` that performs a **Deep Copy**. It must instantiate a *new* `b_inst` for `a2` and copy its internal `val` manually. `a2.b_inst = new(a1.b_inst.val);`

### Q3: Data Structures
If you need to model a sparse 4GB memory, which SystemVerilog data structure should you use and why?

**Solution:**
You should use an **Associative Array**.
- **Why:** A dynamic array of 4GB would try to allocate 4GB of physical RAM, which might crash your simulator. An associative array only allocates memory for addresses you actually write to, making it perfect for "sparse" memory models.
- **Example:** `int mem[int unsigned];`

---

## Part 2: Assertions & Coverage

### Q4: Concurrent Assertions
What does the `|=>` operator do in a concurrent assertion property compared to `|->`?

**Solution:**
- `|->` (Overlapping Implication): The consequent condition is evaluated in the **same clock cycle** as the antecedent. `(A |-> B)` means if A is true now, B must be true *now*.
- `|=>` (Non-overlapping Implication): The consequent condition is evaluated in the **next clock cycle**. `(A |=> B)` means if A is true now, B must be true *next cycle*. It is equivalent to `|-> ##1`.

### Q5: Coverage Types
Explain the difference between a Coverpoint and a Cross in Functional Coverage.

**Solution:**
- **Coverpoint:** Tracks the values of a single variable or expression (e.g., did we hit all required values of `address`?).
- **Cross:** Tracks the *combinations* of two or more coverpoints simultaneously (e.g., did we test every `address` range with every `burst_type`?).

---

## Part 3: UVM Architecture

### Q6: UVM Config DB
Write the syntax to `set` a virtual interface named `vif` of type `virtual my_interface` into the `uvm_config_db` for all components under `"*"`.

**Solution:**
```systemverilog
uvm_config_db#(virtual my_interface)::set(null, "*", "vif", vif);
```

### Q7: Monitors vs Drivers
Why does a Monitor use an Analysis Port while a Driver uses a Sequence Item Port?

**Solution:**
- **Driver (Sequence Item Port):** Needs bi-directional communication with a specific Sequencer. It pulls an item (`get_next_item`), drives it, and acknowledges completion (`item_done`). It is a point-to-point connection.
- **Monitor (Analysis Port):** Is purely an observer. It constructs items from bus activity and broadcasts them ("fire and forget") to zero, one, or multiple subscribers (Scoreboards, Coverage collectors) via an `uvm_analysis_port`.

### Q8: m_sequencer vs p_sequencer
Why do we need `p_sequencer` in a sequence if `m_sequencer` already exists?

**Solution:**
- `m_sequencer` is a built-in UVM handle of the generic type `uvm_sequencer_base`. It can't access any custom variables/methods you defined in your specific sequencer class.
- `p_sequencer` is a user-declared handle (`uvm_declare_p_sequencer`) that is cast to your specific sequencer type. You need it when a sequence must read a custom configuration object or virtual interface that is stored inside that specific sequencer.
