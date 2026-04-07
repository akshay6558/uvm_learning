# Checkpoint 07: Monitors and Analysis Ports - SOLUTIONS

## Solutions

1.  **True or False:** A monitor can sometimes drive the reset signal if it sees a protocol violation.
    *   *Answer:* False. Monitors are strictly passive. They *never* drive signals.

2.  **What UVM class is used to broadcast transactions from a monitor to other components?**
    *   *Answer:* `uvm_analysis_port`

3.  **If a monitor calls `write()` on its analysis port, but nothing is connected to it, what happens?**
    *   *Answer:* Nothing happens. No error is thrown. This is the nature of a broadcast mechanism.

4.  **Why do we instantiate the analysis port in the `build_phase` instead of the `run_phase`?**
    *   *Answer:* Because structural connections (connecting ports to exports) happen in the `connect_phase`. The port must be instantiated *before* the connect phase.

5.  **In an active agent, both the driver and the monitor observe the interface. Why do we need the monitor?**
    *   *Answer:* The driver knows what it *intends* to send, but the monitor captures what *actually* happens on the physical pins. This provides an independent check. Furthermore, the monitor's output is used by scoreboards and coverage collectors; the driver should not be burdened with this reporting task.
