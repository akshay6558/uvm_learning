# Checkpoint 08: Scoreboards and TLM Connections - SOLUTIONS

## Q1: What is the required name of the function you must implement in a scoreboard when using `uvm_analysis_imp`?
**Solution:**
You must implement a function named `write()` (e.g., `function void write(my_seq_item item);`).

## Q2: If a scoreboard needs to receive transactions from TWO different monitors (e.g., an AXI Master Monitor and an AXI Slave Monitor), why can't you simply use two `uvm_analysis_imp` ports in the scoreboard?
**Solution:**
Because SystemVerilog does not support function overloading. Both `uvm_analysis_imp` ports require the component to implement a function named `write()`. You cannot have two `write()` functions in the same class, so the compiler would throw an error. (Note: UVM provides macros like ``uvm_analysis_imp_decl` to create custom write functions like `write_a()` and `write_b()`, but there's a better approach using FIFOs).

## Q3: What is the recommended component to use inside a scoreboard to solve the problem described in Q2?
**Solution:**
Use `uvm_tlm_analysis_fifo`. It handles the `write()` function internally and stores the transactions. The scoreboard can then pull transactions from multiple FIFOs using a blocking `get()` task in its `run_phase()`.

## Q4: In the AXI scoreboard we built, we used an associative array (`logic [31:0] memory [logic [31:0]]`). What is the purpose of checking `memory.exists(item.addr)` before reading?
**Solution:**
In SystemVerilog, reading from a non-existent key in an associative array can return an unknown value (`'x`) or the default value (`0`), which could lead to a false match or misleading error. Checking `.exists()` ensures that the testbench actually initialized or wrote to that memory address before attempting to read and compare against it.