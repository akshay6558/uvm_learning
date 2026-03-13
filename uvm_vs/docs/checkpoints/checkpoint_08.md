# Checkpoint 8: Scoreboard Design

Review your understanding of UVM Scoreboards.

## Questions

1. True or False: A UVM scoreboard connects directly to the virtual interface to sample expected and actual transactions.
   - Answer:

2. What is the primary function of a `uvm_tlm_analysis_fifo` in a UVM scoreboard?
   - Answer:

3. In a scoreboard's `run_phase()`, if an expected transaction does not arrive when an actual transaction is received (or vice versa), what problem might occur?
   - Answer:

4. Briefly describe the basic logic flow for comparing transactions within a scoreboard.
   - Answer:

5. Why is a standard TLM FIFO (`uvm_tlm_fifo`) less suitable than a `uvm_tlm_analysis_fifo` for connecting a scoreboard to a monitor's analysis port?
   - Answer:
