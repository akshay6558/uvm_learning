# Checkpoint 7: Monitors and Scoreboards

## Task: Understanding UVM Monitors and TLM

### Questions to Answer:

1. **What is the main difference between a `uvm_driver` and a `uvm_monitor`?**
   - Answer:

2. **Why does the monitor use an `uvm_analysis_port` instead of a `uvm_put_port` or returning a value?**
   - Answer:

3. **In the scoreboard, why do we need to use `\`uvm_analysis_imp_decl` if we have two monitors (e.g. expected and actual)?**
   - Answer:

4. **When capturing a transaction in an AXI monitor, when should you sample the signals (e.g., AWADDR)?**
   - Answer:

### Verification:
After completing, run this thought experiment:
- If a monitor observes a bus and sends a transaction via its analysis port, what happens if NO components are connected to that analysis port?
Your answer:
