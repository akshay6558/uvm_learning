# Checkpoint 7: Monitors and Analysis Ports - SOLUTIONS

## Questions

1. **Passive vs Active:** What is the primary difference between a monitor and a driver in terms of their interaction with the virtual interface?

   **Solution:**
   A monitor is passive; it only reads from the virtual interface and never assigns values to the signals. A driver is active; it drives (assigns) values to the signals on the virtual interface.

2. **Analysis Ports:** Why do we use `uvm_analysis_port` in a monitor instead of just calling a function in the scoreboard directly?

   **Solution:**
   Using an analysis port decouples the monitor from other components. The monitor broadcasts the transaction without knowing who is listening. This allows you to add, remove, or modify subscribers (like scoreboards or coverage collectors) without changing the monitor's code.

3. **Sampling Data:** In an AXI monitor, when exactly should the monitor read the `addr`, `wdata`, and control signals from the interface?

   **Solution:**
   The monitor should read the signals on the clock edge (`@posedge clk`) *only when* there is a successful handshake, which in AXI is indicated by both the `valid` and `ready` signals being high simultaneously.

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

   **Solution:**
   The `uvm_sequence_item` is only created once, outside the `forever` loop. Because UVM objects are passed by reference, `ap.write()` broadcasts a handle to the *same* object every time. Subsequent transactions will overwrite the data in the object, corrupting previously broadcasted transactions if the receivers are still processing them.
   **Fix:** The object must be created *inside* the `forever` loop, right before sampling the data, so every transaction is a unique object in memory.
