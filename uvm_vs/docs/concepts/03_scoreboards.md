# Concept 3: Scoreboards

## What is a Scoreboard?

A `uvm_scoreboard` is the **verification brain** of the testbench. It receives transactions from monitors, predicts the expected behavior, and compares it against the actual behavior from the DUT.

### Key Points:
1. Extends `uvm_scoreboard`
2. Connects to monitors via TLM `uvm_analysis_export` and `uvm_analysis_imp`.
3. Often contains a "Predictor" (reference model) and an "Evaluator" (comparator).
4. Reports errors (`uvm_error`) when expected != actual.

## Scoreboard Architecture

A typical scoreboard needs to compare transactions coming from two different sources (e.g., an input monitor and an output monitor).

Since a component can only have one `write()` method for a given type natively, we use UVM's **``uvm_analysis_imp_decl`** macro to declare multiple `write` functions with different suffixes.

### Example: Handling two streams

```systemverilog
// 1. Declare custom macros for different write implementations
`uvm_analysis_imp_decl(_expected)
`uvm_analysis_imp_decl(_actual)

class my_scoreboard extends uvm_scoreboard;

  // 2. Declare the implementation ports
  uvm_analysis_imp_expected#(my_item, my_scoreboard) exp_port;
  uvm_analysis_imp_actual#(my_item, my_scoreboard)   act_port;

  // Storage for transactions
  my_item expected_queue[$];

  function void build_phase(uvm_phase phase);
    exp_port = new("exp_port", this);
    act_port = new("act_port", this);
  endfunction

  // 3. Implement the custom write methods
  virtual function void write_expected(my_item txn);
    // Store expected transaction
    expected_queue.push_back(txn);
  endfunction

  virtual function void write_actual(my_item act_txn);
    my_item exp_txn;

    // Check if we have an expected transaction to compare
    if (expected_queue.size() == 0) begin
      `uvm_error("SCB", "Received actual without expected!")
      return;
    end

    exp_txn = expected_queue.pop_front();

    // Compare
    if (exp_txn.data != act_txn.data) begin
      `uvm_error("SCB", $sformatf("Mismatch! Exp: %0h, Act: %0h", exp_txn.data, act_txn.data))
    end else begin
      `uvm_info("SCB", "Match!", UVM_LOW)
    end
  endfunction

endclass
```

## AXI Scoreboard Strategy:

For an AXI memory interconnect or slave, the scoreboard typically needs to act like an associative array (memory model):
1. **On Write:** Store the `data` at the `address` in the internal memory model.
2. **On Read:** Retrieve the expected data from the internal memory model based on the `address`, and compare it to the `rdata` received from the actual transaction.

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
