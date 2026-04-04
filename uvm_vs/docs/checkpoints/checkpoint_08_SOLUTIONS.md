# Checkpoint 8: Scoreboards and FIFOs - SOLUTIONS

## Conceptual Questions

### 1. What base class should a scoreboard extend from?
- **Answer**: `uvm_scoreboard`

### 2. Why do we typically use `uvm_tlm_analysis_fifo` in a scoreboard instead of a standard `uvm_analysis_imp`?
- **Answer**: An `imp` requires a `write()` function which cannot consume time. A scoreboard often needs to wait for both an expected transaction and an actual transaction to arrive, which takes time. FIFOs safely buffer incoming transactions so the scoreboard can use a blocking `get()` in its `run_phase` loop to process them when it's ready.

### 3. If you use a `uvm_tlm_analysis_fifo`, what method do you call to retrieve a transaction from it during the `run_phase`?
- **Answer**: `get(transaction_handle)`

### 4. What method built into the `uvm_sequence_item` is typically used to check if expected data matches actual data?
- **Answer**: `compare(rhs_object)`

---
## Practical Task: Scoreboard Connections and Logic

### 5. Fill in the structural requirements for the Scoreboard:

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(my_scoreboard)

  // 1. Declare two uvm_tlm_analysis_fifos (parameterized with axi_seq_item)
  // Name them expected_fifo and actual_fifo.
  // SOLUTION:
  uvm_tlm_analysis_fifo #(axi_seq_item) expected_fifo;
  uvm_tlm_analysis_fifo #(axi_seq_item) actual_fifo;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // 2. Instantiate the two FIFOs
    // SOLUTION:
    expected_fifo = new("expected_fifo", this);
    actual_fifo   = new("actual_fifo", this);
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item exp_tx, act_tx;

    forever begin
      // 3. Retrieve transactions from both FIFOs
      // Note: This needs to block until data is available in BOTH.
      // SOLUTION:
      expected_fifo.get(exp_tx);
      actual_fifo.get(act_tx);

      // 4. Compare the transactions
      // Use the built in transaction compare method.
      // Throw a UVM_ERROR if they don't match, UVM_INFO if they do.
      // SOLUTION:
      if (exp_tx.compare(act_tx)) begin
        `uvm_info("SCOREBOARD", "Match found!", UVM_MEDIUM)
      end else begin
        `uvm_error("SCOREBOARD", $sformatf("Mismatch! Expected:\n%s\nActual:\n%s",
                                           exp_tx.sprint(), act_tx.sprint()))
      end
    end
  endtask
endclass
```

### 6. Environment Connections

```systemverilog
class my_env extends uvm_env;
  my_predictor  pred;
  my_scoreboard sb;
  axi_agent     out_agent; // Contains out_agent.monitor.ap

  // ... (build phase omitted for brevity) ...

  function void connect_phase(uvm_phase phase);
    // 5. Connect Predictor's AP to Scoreboard's Expected FIFO Export
    // (Assume predictor's port is named 'expected_ap')
    // SOLUTION:
    pred.expected_ap.connect(sb.expected_fifo.analysis_export);

    // 6. Connect Output Monitor's AP to Scoreboard's Actual FIFO Export
    // (Assume monitor's port is named 'ap')
    // SOLUTION:
    out_agent.monitor.ap.connect(sb.actual_fifo.analysis_export);
  endfunction
endclass
```