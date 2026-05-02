# Checkpoint 07: Monitors and Analysis Ports (SOLUTIONS)

1. What is the primary difference between a driver and a monitor?
   **Answer:** A driver is active and drives signals onto the interface based on sequence items. A monitor is passive; it only observes/samples interface signals and reconstructs them into sequence items. A monitor never drives the bus.

2. Why is the `write()` method of a `uvm_analysis_port` considered non-blocking? What happens if a connected component takes a long time to process the transaction?
   **Answer:** It is non-blocking so the monitor isn't delayed while observing the bus. If a receiver takes a long time, it blocks the current thread, potentially causing the monitor to miss subsequent interface activity. This is why receivers (like scoreboards) must process `write()` calls quickly, usually by storing the item in a FIFO.

3. You need to send observed transactions from a monitor to both a scoreboard and a coverage collector. How does the `uvm_analysis_port` handle this?
   **Answer:** The `uvm_analysis_port` inherently supports a one-to-many broadcast pattern. When `write()` is called, the port iterates through all connected subscribers and calls their respective `write()` functions automatically.

4. What happens if a monitor calls `ap.write(item)` but nothing is connected to the analysis port `ap`?
   **Answer:** The transaction is simply dropped. No error or warning is generated. This allows the monitor to be highly reusable regardless of the surrounding environment.

5. Write the SystemVerilog code to declare and instantiate a `uvm_analysis_port` parameterized with `axi_seq_item` inside a monitor class.
   **Answer:**
   ```systemverilog
   class my_monitor extends uvm_monitor;
     uvm_analysis_port #(axi_seq_item) ap; // Declaration

     function void build_phase(uvm_phase phase);
       super.build_phase(phase);
       ap = new("ap", this); // Instantiation
     endfunction
   endclass
   ```
