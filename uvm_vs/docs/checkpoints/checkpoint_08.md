# Checkpoint 08: Scoreboarding and Subscribers

## Instructions
Answer the following questions based on your understanding of UVM Scoreboards and Analysis Ports. Edit this file directly.

### Q1: What is the primary role of a scoreboard in a UVM environment?
**Your Answer:**
[Type your answer here]

### Q2: How does a scoreboard typically receive transactions from monitors?
**Your Answer:**
[Type your answer here]

### Q3: What is the difference between an `uvm_analysis_imp` and a `uvm_tlm_analysis_fifo` in the context of receiving transactions?
**Your Answer:**
[Type your answer here]

### Q4: When a monitor broadcasts an item using `item_port.write(item)`, does it wait for the scoreboard to finish processing the item?
**Your Answer:**
[Type your answer here]

### Q5: Complete the code below to connect an analysis export from an agent to the scoreboard's export in an environment.

```systemverilog
class my_env extends uvm_env;
  my_agent     agent;
  my_scoreboard scb;
  // ... build phase ...

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // TODO: Connect the agent's monitor port ('item_port' inside agent)
    // to the scoreboard's export named 'scb_export'

  endfunction
endclass
```
