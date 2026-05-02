# Checkpoint 07: Monitors and Analysis Ports

1. What is the primary difference between a driver and a monitor?
   **Answer:**

2. Why is the `write()` method of a `uvm_analysis_port` considered non-blocking? What happens if a connected component takes a long time to process the transaction?
   **Answer:**

3. You need to send observed transactions from a monitor to both a scoreboard and a coverage collector. How does the `uvm_analysis_port` handle this?
   **Answer:**

4. What happens if a monitor calls `ap.write(item)` but nothing is connected to the analysis port `ap`?
   **Answer:**

5. Write the SystemVerilog code to declare and instantiate a `uvm_analysis_port` parameterized with `axi_seq_item` inside a monitor class.
   **Answer:**
