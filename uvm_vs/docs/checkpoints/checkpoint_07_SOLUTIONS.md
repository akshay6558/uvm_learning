# Checkpoint 07: TLM and Scoreboards - SOLUTIONS

## Question 1
What is the primary difference between a `uvm_analysis_port` and a blocking port like `seq_item_port` (used with `get_next_item()`)? Why is `uvm_analysis_port` suited for monitors?

**Solution:**
A `uvm_analysis_port` is non-blocking (fire-and-forget) and supports one-to-many connections. If no one is connected, the transaction is safely dropped. A blocking port like `seq_item_port` expects a one-to-one connection and will block execution (e.g., waiting for the driver to be ready). `uvm_analysis_port` is perfect for monitors because a monitor's job is just to passively broadcast what it sees on the bus without altering the timing or waiting for subscribers (like scoreboards or coverage collectors) to process the data.

## Question 2
You want your scoreboard to receive transactions from both a `master_monitor` and a `slave_monitor`. Why do you need to use macros like `` `uvm_analysis_imp_decl `` instead of just instantiating two `uvm_analysis_imp` ports?

**Solution:**
When you instantiate a `uvm_analysis_imp` port, UVM expects the class holding the port to implement a function exactly named `write()`. If you instantiate two identical `uvm_analysis_imp` ports, they would both try to call `write()`, and the compiler wouldn't know which data came from which port. Furthermore, SystemVerilog does not allow two functions with the same name in the same class (no function overloading by port source). The `` `uvm_analysis_imp_decl `` macro generates a custom port class that calls a uniquely named function (like `write_master` or `write_slave`).

## Question 3
Explain the "Predictor-Comparator" model used in the `axi_scoreboard.sv`. What does the scoreboard do when it receives a transaction in `write_master` vs `write_slave`?

**Solution:**
- **Predictor (write_master):** When the scoreboard receives the stimulus (master request), it updates its internal model (e.g., an associative array acting as memory) and predicts what the DUT/slave's response *should* be. It stores this prediction.
- **Comparator (write_slave):** When the scoreboard receives the actual response from the DUT (slave response), it compares this actual data against the predicted data it stored earlier. If they match, the test passes; if not, it throws a UVM error.

## Question 4
In `axi_scoreboard.sv`, why do we push the expected response into a queue (e.g., `expected_bresp_q`) during `write_master` instead of checking the response immediately?

**Solution:**
Because UVM transactions represent physical bus behavior, there is a delay in time between the master sending the request and the slave providing the response. During `write_master`, the response hasn't happened yet. We must queue our prediction and wait for the `write_slave` function to be called by the slave monitor. Using a queue allows the scoreboard to handle pipelined or delayed transactions correctly.