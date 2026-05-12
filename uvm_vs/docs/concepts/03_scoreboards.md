# Concept 3: Scoreboards

## What is a Scoreboard?

A `uvm_scoreboard` is the primary checking mechanism in a UVM testbench. Its job is to verify that the Design Under Test (DUT) behaved correctly based on the applied stimulus.

### Typical Responsibilities:
1. Receive input transactions going INTO the DUT.
2. Predict the expected output.
3. Receive actual output transactions coming FROM the DUT.
4. Compare expected vs. actual results.
5. Report errors (e.g., via `uvm_error`) if they don't match.

## Standard Architecture

A robust scoreboard usually consists of two conceptual parts (which might be in the same class or separate classes):

1. **The Predictor (Reference Model):** Calculates expected results.
2. **The Comparator (Checker):** Compares expected vs actual.

### Connecting to the World

Scoreboards receive data via Analysis Imp ports. Because a scoreboard typically needs to receive from multiple sources (e.g., an input monitor and an output monitor), it uses specific TLM macros (`uvm_analysis_imp_decl`) to create uniquely named `write()` functions.

```systemverilog
// 1. Declare custom Imps to allow multiple write functions
`uvm_analysis_imp_decl(_expected)
`uvm_analysis_imp_decl(_actual)

class my_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(my_scoreboard)

  // 2. Declare the ports
  uvm_analysis_imp_expected #(my_transaction, my_scoreboard) exp_imp;
  uvm_analysis_imp_actual   #(my_transaction, my_scoreboard) act_imp;

  // Storage for expected transactions
  my_transaction expected_queue[$];

  function new(string name, uvm_component parent);
    super.new(name, parent);
    exp_imp = new("exp_imp", this);
    act_imp = new("act_imp", this);
  endfunction

  // 3. Implement custom write functions
  virtual function void write_expected(my_transaction t);
    // Usually: Predict output and store in queue
    expected_queue.push_back(t);
  endfunction

  virtual function void write_actual(my_transaction t);
    // Usually: Compare actual 't' against expected_queue
    my_transaction exp;
    if (expected_queue.size() == 0) begin
      `uvm_error("SCBD", "Received actual without an expected!")
      return;
    end
    exp = expected_queue.pop_front();
    if (!exp.compare(t)) begin
       `uvm_error("SCBD", "Mismatch detected!")
    end
  endfunction
endclass
```
