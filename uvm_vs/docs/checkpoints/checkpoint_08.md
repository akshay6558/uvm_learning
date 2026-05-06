# Checkpoint 8: Scoreboards and Predictors

Review Phase 3 concepts and test your knowledge.

## Question 1: Predictor Role
In a standard UVM architecture, what is the primary purpose of the Predictor component?
[Your Answer Here]

## Question 2: Why FIFOs?
Why do Scoreboards typically use `uvm_tlm_analysis_fifo` instead of simply implementing a `write()` function like a `uvm_subscriber`?
[Your Answer Here]

## Question 3: FIFO Get
What happens when you call `get(tx)` on a `uvm_tlm_analysis_fifo` that is currently empty?
[Your Answer Here]

## Question 4: Predictor Connection
If your predictor needs to observe traffic entering the DUT, which specific component's `uvm_analysis_port` should you connect to the predictor's export?
[Your Answer Here]