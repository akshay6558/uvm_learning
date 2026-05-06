# Checkpoint 7: TLM Communication

Review Phase 3 concepts and test your knowledge.

## Question 1: TLM Port Types
What is the primary difference between a `uvm_analysis_port` and standard SystemVerilog mechanisms (like mailboxes or queues) for passing data?
[Your Answer Here]

## Question 2: Subscriber Implementation
When you inherit from `uvm_subscriber`, what virtual function are you absolutely required to implement, and when does it execute?
[Your Answer Here]

## Question 3: Non-blocking behavior
If a monitor has a `uvm_analysis_port` and calls `ap.write(tx)`, but no one has connected to the port, what happens to the simulation? Does it crash, hang, or continue?
[Your Answer Here]

## Question 4: Connection Phase
In which UVM phase should you call the `.connect()` method to link an analysis port to an analysis export?
[Your Answer Here]