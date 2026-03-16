# Checkpoint 07 Solutions

**Goal:** Verify your understanding of UVM Scoreboards.

## Questions

1. **What is the primary role of a `uvm_scoreboard`?**
   - [ ] Generate random stimulus
   - [ ] Measure functional coverage
   - [x] Verify data integrity by comparing expected and actual results
   - [ ] Monitor signals on the DUT interface

2. **A typical scoreboard needs at least two inputs. What are they?**
   - [x] Expected Data and Actual Data
   - [ ] Clock and Reset
   - [ ] Request and Response
   - [ ] Master Agent and Slave Agent

3. **What is the purpose of `uvm_analysis_imp_decl` macros?**
   - [ ] To declare analysis ports for monitors
   - [x] To create uniquely named `write` functions for different inputs
   - [ ] To implement expected data queues
   - [ ] To generate scoreboard reports

4. **Why are Associative Arrays commonly used in AXI scoreboards?**
   - [ ] AXI transactions are always in-order
   - [x] AXI transactions can complete out-of-order, and data needs to be stored by address
   - [ ] Associative arrays are faster than queues
   - [ ] UVM requires them for `uvm_analysis_imp`

5. **Write a SystemVerilog snippet declaring an associative array to store 32-bit data by a 32-bit address.**

```systemverilog
logic [31:0] expected_mem [logic[31:0]];
```
