# Checkpoint 8: Scoreboards & TLM Connections - SOLUTIONS

## Task: Evaluate understanding of the predictor-comparator pattern and component integration

### Instructions:
Answer the following questions based on your work in `axi_scoreboard.sv` and `axi_env.sv`.

### Questions to Answer:

1. **What is the difference between a `uvm_analysis_port` and a `uvm_analysis_imp`?**
   - Answer: **✅ `uvm_analysis_port` is the broadcaster (used by monitors to send transactions), while `uvm_analysis_imp` is the receiver/export (used by scoreboards or coverage collectors to receive transactions and trigger the `write()` function).**

2. **In `axi_scoreboard.sv`, why do we need to store data in an associative array (`int expected_memory[int];`) during writes?**
   - Answer: **✅ The associative array acts as the predictor or golden memory model. During writes, we store the expected data at a specific address so that when a read occurs later at that address, the comparator knows what data the DUT *should* return.**

3. **In the scoreboard's `write()` function, what information is passed in the argument `item`? Where did it originate?**
   - Answer: **✅ The `item` is an `axi_seq_item` transaction containing the address, data, and response type. It originated from the Monitor, which passively collected it from the bus and broadcasted it via the analysis port.**

4. **In which UVM phase should TLM components like monitors and scoreboards be connected using `connect()`?**
   - Answer: **✅ They must be connected in the `connect_phase`. Attempting to connect them in `build_phase` will lead to null object errors because components lower in the hierarchy might not be built yet.**

5. **A scoreboard receives a read transaction at an address that has not been written to yet. How should the scoreboard handle this scenario?**
   - Answer: **✅ The predictor should recognize the uninitialized state (e.g., checking if the key `exists` in the associative array) and issue a warning (`uvm_warning`) indicating that it cannot compare the read data against an expected value.**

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
**✅ The connection (`agent.monitor.ap.connect(...)`) is incorrectly placed in the `build_phase`. During the `build_phase` of the environment, `agent.monitor` has not been built yet (child components are built top-down). This code will cause a fatal Null Reference Exception. The connection must be moved to the `connect_phase`.**