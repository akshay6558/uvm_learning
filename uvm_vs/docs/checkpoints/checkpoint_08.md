# Checkpoint 8: Scoreboards & TLM Connections

## Task: Evaluate understanding of the predictor-comparator pattern and component integration

### Instructions:
Answer the following questions based on your work in `axi_scoreboard.sv` and `axi_env.sv`.

### Questions to Answer:

1. **What is the difference between a `uvm_analysis_port` and a `uvm_analysis_imp`?**
   - Answer:

2. **In `axi_scoreboard.sv`, why do we need to store data in an associative array (`int expected_memory[int];`) during writes?**
   - Answer:

3. **In the scoreboard's `write()` function, what information is passed in the argument `item`? Where did it originate?**
   - Answer:

4. **In which UVM phase should TLM components like monitors and scoreboards be connected using `connect()`?**
   - Answer:

5. **A scoreboard receives a read transaction at an address that has not been written to yet. How should the scoreboard handle this scenario?**
   - Answer:

### Code Analysis:
Look at this code snippet connecting components in an environment. What is wrong with it?

```systemverilog
class my_env extends uvm_env;
  axi_agent agent;
  axi_scoreboard scoreboard;

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    agent = axi_agent::type_id::create("agent", this);
    scoreboard = axi_scoreboard::type_id::create("scoreboard", this);

    // Connect monitor to scoreboard
    agent.monitor.ap.connect(scoreboard.item_collected_export);
  endfunction

endclass
```

Your answer:
