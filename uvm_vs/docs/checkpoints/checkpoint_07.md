# Checkpoint 07: TLM and Scoreboards

Answer the following questions to test your understanding of Transaction Level Modeling and Scoreboards in UVM.

## Question 1
What is the primary difference between a `uvm_analysis_port` and a blocking port like `seq_item_port` (used with `get_next_item()`)? Why is `uvm_analysis_port` suited for monitors?

*Your Answer:*
[Type your answer here]

## Question 2
You want your scoreboard to receive transactions from both a `master_monitor` and a `slave_monitor`. Why do you need to use macros like `` `uvm_analysis_imp_decl `` instead of just instantiating two `uvm_analysis_imp` ports?

*Your Answer:*
[Type your answer here]

## Question 3
Explain the "Predictor-Comparator" model used in the `axi_scoreboard.sv`. What does the scoreboard do when it receives a transaction in `write_master` vs `write_slave`?

*Your Answer:*
[Type your answer here]

## Question 4
In `axi_scoreboard.sv`, why do we push the expected response into a queue (e.g., `expected_bresp_q`) during `write_master` instead of checking the response immediately?

*Your Answer:*
[Type your answer here]

---
*Once completed, compare your answers with `checkpoint_07_SOLUTIONS.md`.*