# Checkpoint 8: Scoreboards

## Task: Understanding the data checking logic

### Questions to Answer:

1. **What type of port does a scoreboard need to receive transactions from a monitor?**
   - Answer:

2. **What function *must* be implemented in the scoreboard if it has a `uvm_analysis_imp`?**
   - Answer:

3. **In the `axi_env.sv` file, in which phase is the monitor's port connected to the scoreboard's export?**
   - Answer:

4. **Why do we often use an associative array (`logic [31:0] ref_mem [int]`) in an AXI scoreboard instead of a simple queue?**
   - Answer:

5. **If a read transaction arrives at the scoreboard for an address that has never been written to, what should the scoreboard do?**
   - Answer: