# Checkpoint 9: Functional Coverage - SOLUTIONS

## Answers

1. **True or False: Code coverage measures the same metric as functional coverage, answering "Did we test all intended features?"**
   - **Answer:** False. Code coverage simply measures which lines of RTL were executed. Functional coverage, defined by verification engineers via covergroups, explicitly measures whether intended scenarios and features were successfully tested.

2. **In a UVM component, how is a covergroup typically sampled?**
   - **Answer:** A covergroup is typically sampled explicitly using its built-in `sample()` method (e.g., `my_cg.sample();`) after relevant variables have been updated with transaction data. This often happens inside a `write()` method or a run_phase loop.

3. **What does a `coverpoint` do within a `covergroup`? Give an example.**
   - **Answer:** A `coverpoint` specifies a particular variable (or expression) whose values should be tracked and divided into "bins" for coverage tracking. For example, `cp_addr: coverpoint tr.addr { bins low = {[0:100]}; }` tracks the `addr` field of a transaction.

4. **Explain the purpose of a `cross` within a covergroup.**
   - **Answer:** A `cross` combines two or more coverpoints to ensure that the intersection of their values has occurred. This tests complex states. For example, crossing an address coverpoint with a read/write control coverpoint ensures both reads and writes occurred at all targeted address ranges, not just generally anywhere.

5. **Why is a `uvm_subscriber` an ideal base class for implementing functional coverage components?**
   - **Answer:** A `uvm_subscriber` already provides a built-in analysis export and requires the implementation of a `write()` method. This makes it straightforward to connect to a monitor's analysis port and trigger coverage sampling every time a new transaction is observed.
