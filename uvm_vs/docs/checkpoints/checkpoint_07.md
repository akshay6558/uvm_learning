# Checkpoint 7: Scoreboard Basics

## Task 1: Understanding the Role of the Scoreboard

### Question 1: What is the primary function of a scoreboard in UVM?
- Your answer:

### Question 2: Is the scoreboard an active or passive component? Why?
- Your answer:

---

## Task 2: Implement Scoreboard Port Connections

### Requirement:
You have a scoreboard that needs to receive expected transactions from a reference model and actual transactions from the DUT.

### Your Implementation:

```systemverilog
class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  // TODO: Declare analysis exports


  // TODO: Declare TLM FIFOs


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // TODO: Instantiate TLM FIFOs

  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    // TODO: Connect exports to FIFOs

  endfunction
endclass
```

---

## Task 3: Scoreboard Data Flow Questions

### 1. **Why do we use `uvm_tlm_analysis_fifo` instead of directly connecting analysis ports to a `write()` function?**
- Your answer:

### 2. **In what phase is the `connect_phase` called, and what is its purpose?**
- Your answer:

### 3. **If `act_fifo.get(txn)` is called when the FIFO is empty, what happens?**
- Your answer:

---

## Task 4: Simple Comparison Logic

### Implement the run_phase logic to compare expected and actual transactions. Assume `axi_seq_item` has a `compare()` method.

```systemverilog
// Inside the scoreboard class:
virtual task run_phase(uvm_phase phase);
  axi_seq_item act_txn, exp_txn;

  // YOUR CODE: Use an infinite loop to retrieve transactions from FIFOs and compare them.
  // Print a UVM_ERROR if they do not match.




endtask
```

---

## Integration Questions:

### 1. **How is the scoreboard connected to the monitor in the environment (`env`) class?**
```systemverilog
// Example of connecting agent's monitor to scoreboard in env:
// YOUR CODE:


```

### 2. **What would happen if the reference model was faster than the DUT and produced more expected transactions?**
- Your answer:
