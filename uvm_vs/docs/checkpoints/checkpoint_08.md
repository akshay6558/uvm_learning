# Checkpoint 08: Scoreboards and TLM Connections

## Task 1: Understanding Scoreboards

### Question 1: What is the primary purpose of a UVM scoreboard?
- Your answer:

### Question 2: Why do we typically use `uvm_tlm_analysis_fifo` inside a scoreboard instead of connecting exports directly to comparison functions?
- Your answer:

### Question 3: What is the difference between a predictor and a comparator in a scoreboard?
- Your answer:

---

## Task 2: Implement Scoreboard Connections

### Requirement:
Fill in the missing TLM connection code in the environment class.

```systemverilog
class my_env extends uvm_env;
  `uvm_component_utils(my_env)

  my_agent       agent;
  my_scoreboard  scoreboard;

  function void build_phase(uvm_phase phase);
    agent = my_agent::type_id::create("agent", this);
    scoreboard = my_scoreboard::type_id::create("scoreboard", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    // TODO 1: Connect the agent's monitor analysis port (item_collected_port)
    // to the scoreboard's analysis export (actual_export)

    // YOUR CODE HERE

  endfunction
endclass
```

---

## Task 3: Scoreboard Data Retrieval

### Question 4: Inside the scoreboard's `run_phase`, what is the standard method used to retrieve transactions from a `uvm_tlm_analysis_fifo` and does it block?
- Your answer:

---

When you have completed this checkpoint, review your answers against `checkpoint_08_SOLUTIONS.md`.