# Checkpoint 7 Solutions: TLM, Scoreboards, and Coverage

## Question 1: TLM Analysis Ports

What is the main difference between a regular UVM port (e.g., `uvm_put_port`) and a `uvm_analysis_port`? Why do we use analysis ports in monitors?

**Solution:**
A regular UVM port (like `uvm_put_port`) requires exactly ONE connection (one-to-one). A `uvm_analysis_port` is a broadcast port; it can be connected to ZERO, ONE, or MANY subscribers (one-to-many).
We use them in monitors because a monitor's job is simply to observe and broadcast. It shouldn't care if a scoreboard, a coverage collector, a logger, or nothing at all is listening.

## Question 2: `write()` Method

When a monitor calls `ap.write(item)`, does the monitor block and wait for the subscriber (e.g., scoreboard or coverage) to process the item?

**Solution:**
No, the `write()` method in an analysis port is strictly **non-blocking**. The monitor broadcasts the transaction and immediately continues its execution.

## Question 3: Analysis FIFOs

In your `axi_scoreboard.sv`, why did you use `uvm_tlm_analysis_fifo` instead of just exporting an `uvm_analysis_imp` and implementing a `write()` function directly?

**Solution:**
Because a scoreboard often needs to compare transactions that arrive at different times (e.g., expected from master, actual from slave). If we implemented `write()` directly, we would be forced to handle the comparison non-blockingly, which is complex when waiting for the other side. `uvm_tlm_analysis_fifo` automatically queues incoming transactions, allowing the scoreboard's `run_phase` to use blocking `get()` calls to fetch and compare items safely at its own pace.

## Question 4: Cloning Transactions

In the monitor, before broadcasting a transaction via the analysis port, it is highly recommended to clone it:
`ap.write(cast_item.clone());` // Or creating a new item and copying

Why is this important? What bug could occur if you just broadcast the original handle?

**Solution:**
Because objects in SystemVerilog are passed by reference (handle). If you broadcast the original item handle, and then the driver/sequencer modifies that same item for the NEXT transaction, the scoreboard/coverage collector might see the overwritten data before it had a chance to process the old data. Cloning ensures the subscriber gets its own independent snapshot of the transaction.

## Question 5: `uvm_subscriber`

What is the specific requirement when creating a class that extends `uvm_subscriber`? Which method MUST you implement?

**Solution:**
You MUST implement the pure virtual function `write()`. The `uvm_subscriber` base class automatically provides an analysis export, but leaves the implementation of what to do when a transaction arrives up to the user via the `write()` method.
