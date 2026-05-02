# Checkpoint 08: Scoreboards and FIFOs

1. What is the primary function of a `uvm_scoreboard`?
   **Answer:**

2. Why is it dangerous to implement complex checking logic directly inside a scoreboard's `write()` function?
   **Answer:**

3. How does `uvm_tlm_analysis_fifo` solve the synchronization problem between fast monitors and slow checking logic?
   **Answer:**

4. In a scoreboard using FIFOs, do you connect the external monitor's analysis port directly to the FIFO, or do you need an intermediate component? Explain the connection path.
   **Answer:**

5. What method is used inside the scoreboard's `run_phase` to retrieve a transaction from a `uvm_tlm_analysis_fifo`, and is it blocking or non-blocking?
   **Answer:**
