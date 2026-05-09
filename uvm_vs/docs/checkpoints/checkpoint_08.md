# Checkpoint 8: Scoreboard Implementation

## Conceptual Questions

1. **Why does a scoreboard use a `uvm_tlm_analysis_fifo` instead of a standard `uvm_analysis_export`?**
   - Answer:

2. **In a simple memory testbench, what action should the scoreboard take when it receives a WRITE transaction?**
   - Answer:

3. **In the same memory testbench, what action should the scoreboard take when it receives a READ transaction?**
   - Answer:

4. **What is the difference between "In-Order" and "Out-of-Order" checking in a scoreboard?**
   - Answer:

## Practical Exercise

Assume you have an associative array `bit [31:0] expected_mem [int]` and you receive a read transaction `rx_item` with fields `.addr` and `.rdata`.

Write a snippet of code that checks if the address exists in the associative array, and if it does, compares the actual data against the expected data, logging a `UVM_INFO` on success or a `UVM_ERROR` on failure.

```systemverilog
// Write your snippet here:

```
