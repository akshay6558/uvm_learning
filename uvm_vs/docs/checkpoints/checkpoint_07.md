# Checkpoint 7: TLM, Scoreboards, and Coverage

**Instructions:** Answer the following questions based on your work in Phase 3. Provide code snippets where appropriate.

## Question 1: TLM Analysis Ports

What is the main difference between a regular UVM port (e.g., `uvm_put_port`) and a `uvm_analysis_port`? Why do we use analysis ports in monitors?

**Your Answer:**
[Write your answer here]


## Question 2: `write()` Method

When a monitor calls `ap.write(item)`, does the monitor block and wait for the subscriber (e.g., scoreboard or coverage) to process the item?

**Your Answer:**
[Write your answer here]


## Question 3: Analysis FIFOs

In your `axi_scoreboard.sv`, why did you use `uvm_tlm_analysis_fifo` instead of just exporting an `uvm_analysis_imp` and implementing a `write()` function directly?

**Your Answer:**
[Write your answer here]


## Question 4: Cloning Transactions

In the monitor, before broadcasting a transaction via the analysis port, it is highly recommended to clone it:
`ap.write(cast_item.clone());` // Or creating a new item and copying

Why is this important? What bug could occur if you just broadcast the original handle?

**Your Answer:**
[Write your answer here]


## Question 5: `uvm_subscriber`

What is the specific requirement when creating a class that extends `uvm_subscriber`? Which method MUST you implement?

**Your Answer:**
[Write your answer here]
