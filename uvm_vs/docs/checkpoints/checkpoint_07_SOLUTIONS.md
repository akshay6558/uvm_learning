# Checkpoint 7: TLM Communication (SOLUTIONS)

## Question 1: TLM Port Types
What is the primary difference between a `uvm_analysis_port` and standard SystemVerilog mechanisms (like mailboxes or queues) for passing data?

**Solution:**
A `uvm_analysis_port` is designed for one-to-many, non-blocking broadcast communication. When `write()` is called, the transaction is immediately pushed to all connected listeners without consuming simulation time. Standard mailboxes are point-to-point (one-to-one) and typically involve blocking operations (waiting if the mailbox is full or empty).

## Question 2: Subscriber Implementation
When you inherit from `uvm_subscriber`, what virtual function are you absolutely required to implement, and when does it execute?

**Solution:**
You must implement the pure virtual `function void write(T t)`. It executes immediately, zero-time, precisely when the connected broadcaster (e.g., monitor) calls `ap.write(tx)`.

## Question 3: Non-blocking behavior
If a monitor has a `uvm_analysis_port` and calls `ap.write(tx)`, but no one has connected to the port, what happens to the simulation? Does it crash, hang, or continue?

**Solution:**
It continues normally. A `uvm_analysis_port` can safely broadcast to zero listeners. This decoupling is a major advantage of TLM—the monitor doesn't care if anyone is listening.

## Question 4: Connection Phase
In which UVM phase should you call the `.connect()` method to link an analysis port to an analysis export?

**Solution:**
The `connect_phase`. Topology creation happens in the `build_phase`, and connection of those instantiated components happens in the `connect_phase`.