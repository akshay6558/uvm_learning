# Checkpoint 8: Scoreboards - SOLUTIONS

## Task: Understanding the data checking logic

### Questions to Answer:

1. **What type of port does a scoreboard need to receive transactions from a monitor?**
   - ✅ **Solution:** A `uvm_analysis_imp` (Analysis Implementation Port) or `uvm_analysis_export` connected to a local `uvm_tlm_analysis_fifo`.

2. **What function *must* be implemented in the scoreboard if it has a `uvm_analysis_imp`?**
   - ✅ **Solution:** The `write()` function. E.g., `virtual function void write(axi_seq_item item);`

3. **In the `axi_env.sv` file, in which phase is the monitor's port connected to the scoreboard's export?**
   - ✅ **Solution:** The `connect_phase`.

4. **Why do we often use an associative array (`logic [31:0] ref_mem [int]`) in an AXI scoreboard instead of a simple queue?**
   - ✅ **Solution:** AXI is a memory-mapped protocol. Reads can happen to any address at any time, not necessarily in the exact same order they were written. An associative array easily models a sparse memory space, allowing the scoreboard to look up the expected data by its specific address.

5. **If a read transaction arrives at the scoreboard for an address that has never been written to, what should the scoreboard do?**
   - ✅ **Solution:** It depends on the specific DUT requirements, but generally, it should issue a `uvm_warning` (or error) indicating a read from an uninitialized address, because the expected read data is unknown.