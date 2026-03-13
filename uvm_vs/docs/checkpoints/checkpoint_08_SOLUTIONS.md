# Checkpoint 8: Scoreboard Design - SOLUTIONS

## Answers

1. **True or False: A UVM scoreboard connects directly to the virtual interface to sample expected and actual transactions.**
   - **Answer:** False. A scoreboard typically connects to monitors (or other components like reference models) via analysis ports to receive transactions. It rarely connects directly to the virtual interface.

2. **What is the primary function of a `uvm_tlm_analysis_fifo` in a UVM scoreboard?**
   - **Answer:** It buffers incoming transactions from analysis ports (which are non-blocking and immediate) until the scoreboard's comparing logic is ready to process them. This prevents transactions from being lost if they arrive faster than they can be compared.

3. **In a scoreboard's `run_phase()`, if an expected transaction does not arrive when an actual transaction is received (or vice versa), what problem might occur?**
   - **Answer:** The scoreboard might block indefinitely on the `get()` call for the missing transaction, potentially stalling the verification process or leading to a false pass if timeouts aren't handled correctly. It could indicate a missed transaction by the monitor or a failure in the DUT to respond.

4. **Briefly describe the basic logic flow for comparing transactions within a scoreboard.**
   - **Answer:** First, retrieve one expected transaction and one actual transaction from their respective FIFOs. Second, compare their relevant fields (e.g., address, data, control signals). Finally, report the result (match or mismatch) using UVM messaging.

5. **Why is a standard TLM FIFO (`uvm_tlm_fifo`) less suitable than a `uvm_tlm_analysis_fifo` for connecting a scoreboard to a monitor's analysis port?**
   - **Answer:** A monitor broadcasts using an `uvm_analysis_port`, which expects the connected component to have an analysis export providing a `write()` method. A `uvm_tlm_analysis_fifo` automatically provides this analysis export and `write()` method implementation, whereas a standard `uvm_tlm_fifo` provides blocking/non-blocking `put` exports, requiring an extra adapter component.
