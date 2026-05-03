# Checkpoint 7: Monitors and Analysis Ports - SOLUTIONS

## Task: Understanding the differences and functionality

### Questions to Answer:

1. **What is the primary difference between a `uvm_monitor` and a `uvm_driver`?**
   - ✅ **Solution:** A driver is *active*; it pulls transactions from a sequencer and drives signals onto the interface. A monitor is *passive*; it only observes the interface signals and converts them into transactions to send out via an analysis port. It never drives signals.

2. **Why is a `uvm_analysis_port` called a "broadcast" port?**
   - ✅ **Solution:** Because it can be connected to zero, one, or multiple subscribers. When the monitor calls `write()`, the transaction is sent (broadcast) to all connected components simultaneously.

3. **If no component is connected to a monitor's analysis port, what happens when the monitor calls `ap.write()`?**
   - ✅ **Solution:** Nothing bad happens! The transaction is simply dropped. Analysis ports do not require a connection, unlike blocking ports which would cause an error or hang.

4. **In what phase should the `uvm_analysis_port` be created (`new()`)?**
   - ✅ **Solution:** The `build_phase`.

5. **When should an agent be configured as "passive"?**
   - ✅ **Solution:** When it is attached to an interface where it should only monitor traffic, not generate it. For example, on the output side of a DUT, or when monitoring a bus where another master is driving the traffic. A passive agent does not create a sequencer or a driver.