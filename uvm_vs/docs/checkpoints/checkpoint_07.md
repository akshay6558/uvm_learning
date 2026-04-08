# Checkpoint 7: Monitors and TLM

## Task 1: The Observer Pattern

### Questions:

1. **What is the primary difference between a Driver and a Monitor?**
   - Answer:

2. **Why do we use `uvm_analysis_port` instead of standard TLM ports (like put/get)?**
   - Answer:

3. **Can an analysis port have zero subscribers connected to it? Will it cause an error?**
   - Answer:

---

## Task 2: Implementing the Connection

Write the code snippet to connect a monitor's analysis port (`ap`) to a scoreboard's analysis export (`item_export`) inside an environment's `connect_phase`. Assume you have instantiated `my_agent agent;` and `my_scoreboard scb;`.

```systemverilog
virtual function void connect_phase(uvm_phase phase);
  // YOUR CODE HERE

endfunction
```

---

## Task 3: The `write()` Function Rule

A junior engineer writes the following code in their scoreboard:

```systemverilog
virtual function void write(axi_seq_item trans);
  #10; // Wait for processing delay
  expected_mem[trans.addr] = trans.wdata;
endfunction
```

**Question: What is wrong with this code and why?**
- Answer:
