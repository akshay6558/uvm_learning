# Checkpoint 07: Scoreboarding Basics

**Instructions:** Answer the following questions based on your understanding of UVM scoreboards and the `05_scoreboarding_basics.md` concept guide. Once finished, compare your answers with `checkpoint_07_SOLUTIONS.md`.

---

### Question 1: Purpose of a Scoreboard
In your own words, what is the primary purpose of a UVM scoreboard? How does it differ from a monitor?

*Your Answer:*
```text
[Type your answer here]
```

### Question 2: TLM Connections
A scoreboard needs to receive transactions from monitors. What specific TLM (Transaction Level Modeling) components are typically used to connect a monitor to a scoreboard? (Name both the port on the monitor side and the component/imp on the scoreboard side).

*Your Answer:*
```text
[Type your answer here]
```

### Question 3: The `write()` Function vs FIFOs
There are two common ways for a scoreboard to receive data: using `uvm_analysis_imp` (which requires implementing a `write()` function) or using a `uvm_tlm_analysis_fifo`.
Why might a scoreboard designer choose to use a `uvm_tlm_analysis_fifo` instead of directly implementing `write()`?

*Your Answer:*
```text
[Type your answer here]
```

### Question 4: AXI Protocol Challenges
The AXI protocol introduces specific challenges for scoreboarding compared to simpler protocols like APB or SPI. Describe two of these challenges and explain why they make the scoreboard implementation more complex.

*Your Answer:*
```text
[Type your answer here]
```

### Question 5: Code Analysis
Look at the following pseudo-code for a scoreboard's `run_phase`. Identify at least two potential issues or missing pieces of logic that would make this fail or behave incorrectly for an AXI-like protocol.

```systemverilog
virtual task run_phase(uvm_phase phase);
  axi_seq_item expected_item, actual_item;

  forever begin
    req_fifo.get(expected_item); // From master monitor (requests)
    rsp_fifo.get(actual_item);   // From slave monitor (responses)

    if (expected_item.wdata != actual_item.rdata) begin
      `uvm_error("SCB_FAIL", "Data mismatch!")
    end
  end
endtask
```

*Your Answer:*
```text
[Type your answer here]
```
