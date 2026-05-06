# Checkpoint 8: Scoreboards and Predictors (SOLUTIONS)

## Question 1: Predictor Role
In a standard UVM architecture, what is the primary purpose of the Predictor component?

**Solution:**
The Predictor acts as the Reference Model. It receives the input stimulus targeted for the DUT, calculates the expected output based on the specification, and sends that expected result to the Scoreboard for future comparison.

## Question 2: Why FIFOs?
Why do Scoreboards typically use `uvm_tlm_analysis_fifo` instead of simply implementing a `write()` function like a `uvm_subscriber`?

**Solution:**
A Scoreboard needs to compare two different streams of data: Expected and Actual. A `uvm_subscriber` only has one `analysis_export` and one `write()` function, meaning it can only easily listen to one stream. By using two `uvm_tlm_analysis_fifo`s, the Scoreboard provides two independent "buckets" to collect the two streams simultaneously.

## Question 3: FIFO Get
What happens when you call `get(tx)` on a `uvm_tlm_analysis_fifo` that is currently empty?

**Solution:**
The `get()` task is blocking. It will pause the execution of that specific thread (usually inside the `run_phase`) until a transaction is written into the FIFO, at which point it will unblock and retrieve the transaction.

## Question 4: Predictor Connection
If your predictor needs to observe traffic entering the DUT, which specific component's `uvm_analysis_port` should you connect to the predictor's export?

**Solution:**
You should connect it to the Active Agent's Monitor (the monitor observing the Master/Driver pushing data into the DUT).