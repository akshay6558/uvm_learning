# Checkpoint 7: Scoreboards - SOLUTIONS

## Q1: Explain the difference between `uvm_analysis_port` and `uvm_analysis_imp`. Where is each typically instantiated?
**Solution:**
- `uvm_analysis_port` is the **broadcaster** or sender. It provides the `write()` method that components call to send data out. It is typically instantiated in a **Monitor**.
- `uvm_analysis_imp` is the **receiver** or target. It forces the component it's instantiated in to implement the actual `write()` function. It is typically instantiated in a **Scoreboard** or Subscriber.

## Q2: Why do we need to use `uvm_analysis_imp_decl(_suffix)` macros when a scoreboard receives transactions from multiple different monitors?
**Solution:**
Because SystemVerilog does not support function overloading. If a class implements multiple `uvm_analysis_imp` exports, they all expect the class to implement a function exactly named `write()`. The macros generate new specialized export classes that look for functions named `write_suffix()`, allowing you to have multiple distinct write functions in the same class (e.g., `write_axi_write()` and `write_axi_read()`).

## Q3: In our AXI Scoreboard, what data structure is used to model the memory, and why is it a good choice?
**Solution:**
An **associative array** (`bit [31:0] mem_model [bit [31:0]];`) is used. It is a good choice because it implements a "sparse" memory model. Instead of allocating memory for the entire 32-bit address space (which would be 4GB and crash the simulator), it only allocates memory for the addresses that are actually written to or accessed during the simulation.

## Q4: If a scoreboard receives a Read transaction for an address that has never been written to, how should it handle the expected data?
**Solution:**
The scoreboard should handle this gracefully by checking if the address exists in the associative array (using the `.exists()` method). If it doesn't exist, the memory is uninitialized. The scoreboard should predict a default value (e.g., `0`, or `X` if the testbench supports it) and compare the read data against that default value.
