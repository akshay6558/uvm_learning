# Checkpoint 7: Monitors and Analysis Ports

## Questions

1. **Passive vs Active:** What is the primary difference between a monitor and a driver in terms of their interaction with the virtual interface?

   **Your Answer:**
   ```

   ```

2. **Analysis Ports:** Why do we use `uvm_analysis_port` in a monitor instead of just calling a function in the scoreboard directly?

   **Your Answer:**
   ```

   ```

3. **Sampling Data:** In an AXI monitor, when exactly should the monitor read the `addr`, `wdata`, and control signals from the interface?

   **Your Answer:**
   ```

   ```

4. **Code Fix:** Identify the bug in the following monitor `run_phase` snippet.

   ```systemverilog
   task run_phase(uvm_phase phase);
     axi_seq_item item;
     item = axi_seq_item::type_id::create("item"); // Created once here
     forever begin
       @(posedge vif.clk);
       if (vif.valid && vif.ready) begin
         item.addr = vif.addr;
         item.data = vif.data;
         ap.write(item);
       end
     end
   endtask
   ```

   **Your Answer:**
   ```

   ```
