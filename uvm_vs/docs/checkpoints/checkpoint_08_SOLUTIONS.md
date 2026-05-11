# Checkpoint 8 Solutions: Scoreboards and Predictors

## 1. In UVM, why do we separate the Predictor (Reference Model) from the Scoreboard? Why not put the expected data logic directly inside the Scoreboard?
**Answer:** Separation of concerns. The Predictor is responsible for modeling the DUT's functionality (generating expected behavior). The Scoreboard is strictly a comparator and reporter. This modularity allows you to easily swap out reference models (e.g., replacing a SystemVerilog predictor with a C/C++ reference model via DPI) without touching the scoreboard logic.

## 2. When creating a copy of a transaction inside a Predictor (to modify it into an "expected" response), why do we use `copy()` or `clone()` instead of just assigning the handle (e.g., `expected = t;`)?
**Answer:** Because objects in SystemVerilog are passed by reference. If you assign `expected = t;`, both handles point to the exact same object in memory. Modifying `expected` would corrupt the original transaction `t` that might still be needed by other components (like coverage collectors).

## 3. Look at the `axi_env.sv` code. What phase is used to instantiate the agent, scoreboard, and predictor? What phase is used to connect their ports?
**Answer:** Instantiation happens in the `build_phase`. Connection of TLM ports happens in the `connect_phase`.

## 4. What method is used to retrieve an item from a `uvm_tlm_analysis_fifo`? Is this method blocking or non-blocking?
**Answer:** The `get()` method is used. It is a **blocking** task. It suspends execution of the thread until an item is available in the FIFO.

## 5. In your `axi_scoreboard.sv`, you use the `compare()` method (`exp_tr.compare(act_tr)`). What UVM macro enables this method on your `axi_seq_item`, and what happens if that macro is missing?
**Answer:** The `uvm_field_*` macros (e.g., `` `uvm_field_int(data, UVM_ALL_ON) ``) inside the `` `uvm_object_utils_begin `` block enable built-in methods like `compare()`, `copy()`, and `print()`. If they are missing, `compare()` will either not compare those fields, or you would have to manually implement the `do_compare()` function.
