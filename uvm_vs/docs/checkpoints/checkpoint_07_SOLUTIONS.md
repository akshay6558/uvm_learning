# Checkpoint 07: Monitors and Analysis Ports - SOLUTIONS

## Q1: What is the primary difference between how a `uvm_driver` and a `uvm_monitor` interact with the virtual interface?
**Solution:**
A `uvm_driver` is **active**; it drives values onto the physical pins of the interface to stimulate the DUT. A `uvm_monitor` is **passive**; it only observes (reads) the signals on the interface and should never drive them.

## Q2: Why is the `write()` method of a `uvm_analysis_port` implemented as a `function` instead of a `task`?
**Solution:**
It is a `function` because broadcasting a transaction must happen instantaneously in simulation time (zero delay). A `task` can consume time (e.g., using `#` or `@`), which would block the monitor and potentially cause it to miss subsequent transactions on the interface.

## Q3: True or False: If a monitor broadcasts a transaction via its `analysis_port` and no components are connected to it, the simulation will throw a fatal error.
**Solution:**
**False.** A `uvm_analysis_port` supports zero-to-many connections. If nothing is connected, the `write()` call simply returns, effectively discarding the transaction. This is by design, preventing backpressure.

## Q4: In the monitor's `run_phase`, why is it critical to create a *new* transaction object (`item = my_item::type_id::create("item")`) inside the `forever` loop before broadcasting? What happens if you don't?
**Solution:**
Because objects are passed by reference in SystemVerilog. If you reuse the same object, when you update the fields for transaction #2, it will overwrite the data for transaction #1. Any connected component (like a scoreboard) that stored the reference to transaction #1 will suddenly see transaction #2's data instead. Creating a new object ensures each broadcast is independent.