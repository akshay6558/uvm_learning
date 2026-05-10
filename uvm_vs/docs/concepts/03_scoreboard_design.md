# Concept 3: Scoreboard Design

## Role of a Scoreboard

The Scoreboard is the brain of the verification environment. Its primary job is to determine if the Design Under Test (DUT) behaved correctly.

## Core Responsibilities:
1. Receive transactions from Monitors (Expected and Actual).
2. Predict the expected output (often using a Reference Model).
3. Compare the Actual output against the Expected output.
4. Report successes and errors.

## Basic Structure

A scoreboard usually extends `uvm_scoreboard` and contains TLM exports (imp ports) to receive data.

### TLM Implementations (`uvm_analysis_imp_decl`)

Since a scoreboard often needs to receive transactions from multiple monitors (e.g., input monitor and output monitor), it needs multiple `write()` methods. UVM provides macros to declare distinct port types.

```systemverilog
// Define new port types for distinct write methods
`uvm_analysis_imp_decl(_expected)
`uvm_analysis_imp_decl(_actual)

class my_scoreboard extends uvm_scoreboard;
  // Ports
  uvm_analysis_imp_expected #(txn, my_scoreboard) exp_export;
  uvm_analysis_imp_actual   #(txn, my_scoreboard) act_export;

  // Storage
  txn expected_queue[$];

  // The distinct write methods
  virtual function void write_expected(txn t);
    expected_queue.push_back(t);
  endfunction

  virtual function void write_actual(txn t);
    txn exp;
    if(expected_queue.size() > 0) begin
      exp = expected_queue.pop_front();
      compare_txns(exp, t);
    end else begin
      `uvm_error("SCB", "Received actual without expected!")
    end
  endfunction
endclass
```

## Comparison Logic
Use `t.compare(exp)` if your transaction extends `uvm_sequence_item` and properly implements `do_compare()`. Otherwise, manually compare fields.

```systemverilog
function void compare_txns(txn exp, txn act);
  if(exp.compare(act))
    `uvm_info("SCB", "MATCH!", UVM_LOW)
  else
    `uvm_error("SCB", $sformatf("MISMATCH! Exp: %0h, Act: %0h", exp.data, act.data))
endfunction
```
