# Checkpoint 8: Scoreboards and Predictors

## Questions

### 1. In UVM, why do we separate the Predictor (Reference Model) from the Scoreboard? Why not put the expected data logic directly inside the Scoreboard?
- Your answer:

### 2. When creating a copy of a transaction inside a Predictor (to modify it into an "expected" response), why do we use `copy()` or `clone()` instead of just assigning the handle (e.g., `expected = t;`)?
- Your answer:

### 3. Look at the `axi_env.sv` code. What phase is used to instantiate the agent, scoreboard, and predictor? What phase is used to connect their ports?
- Your answer:

### 4. What method is used to retrieve an item from a `uvm_tlm_analysis_fifo`? Is this method blocking or non-blocking?
- Your answer:

### 5. In your `axi_scoreboard.sv`, you use the `compare()` method (`exp_tr.compare(act_tr)`). What UVM macro enables this method on your `axi_seq_item`, and what happens if that macro is missing?
- Your answer:
