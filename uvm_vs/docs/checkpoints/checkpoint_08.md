# Checkpoint 8: Scoreboards and FIFOs

## Conceptual Questions

### 1. What base class should a scoreboard extend from?
- Your Answer:

### 2. Why do we typically use `uvm_tlm_analysis_fifo` in a scoreboard instead of a standard `uvm_analysis_imp`?
- Your Answer:

### 3. If you use a `uvm_tlm_analysis_fifo`, what method do you call to retrieve a transaction from it during the `run_phase`?
- Your Answer:

### 4. What method built into the `uvm_sequence_item` is typically used to check if expected data matches actual data?
- Your Answer:

---
## Practical Task: Scoreboard Connections and Logic

Imagine a simple scoreboard comparing AXI transactions.

### 5. Fill in the structural requirements for the Scoreboard:

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(my_scoreboard)

  // 1. Declare two uvm_tlm_analysis_fifos (parameterized with axi_seq_item)
  // Name them expected_fifo and actual_fifo.
  // YOUR CODE HERE:


  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // 2. Instantiate the two FIFOs
    // YOUR CODE HERE:

  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item exp_tx, act_tx;

    forever begin
      // 3. Retrieve transactions from both FIFOs
      // Note: This needs to block until data is available in BOTH.
      // YOUR CODE HERE:


      // 4. Compare the transactions
      // Use the built in transaction compare method.
      // Throw a UVM_ERROR if they don't match, UVM_INFO if they do.
      // YOUR CODE HERE:


    end
  endtask
endclass
```

### 6. Environment Connections
Assume you are in `env.sv`. Connect the predictor to the scoreboard's expected FIFO, and the output monitor to the scoreboard's actual FIFO.

```systemverilog
class my_env extends uvm_env;
  my_predictor  pred;
  my_scoreboard sb;
  axi_agent     out_agent; // Contains out_agent.monitor.ap

  // ... (build phase omitted for brevity) ...

  function void connect_phase(uvm_phase phase);
    // 5. Connect Predictor's AP to Scoreboard's Expected FIFO Export
    // (Assume predictor's port is named 'expected_ap')
    // YOUR CODE HERE:

    // 6. Connect Output Monitor's AP to Scoreboard's Actual FIFO Export
    // (Assume monitor's port is named 'ap')
    // YOUR CODE HERE:

  endfunction
endclass
```