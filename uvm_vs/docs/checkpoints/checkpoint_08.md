# Checkpoint 8: Scoreboard Architecture

## Task 1: Scoreboard Concepts

### Question 1: What is the primary role of a Scoreboard in UVM?
- Your answer:

### Question 2: Why do scoreboards use `uvm_analysis_imp_decl` macros?
- Your answer:

### Question 3: What is the difference between an Expected transaction and an Actual transaction?
- Your answer:

---

## Task 2: Implementing a Scoreboard

### Requirement:
Fill in the blanks to set up a basic scoreboard with two inputs (expected and actual).

```systemverilog
// 1. Declare the macros for multiple analysis implementations
`uvm_analysis_imp_decl(_____________)
`uvm_analysis_imp_decl(_____________)

class my_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(my_scoreboard)

  // 2. Declare the exports
  uvm_analysis_imp_expected #(axi_seq_item, my_scoreboard) _____________;
  uvm_analysis_imp_actual   #(axi_seq_item, my_scoreboard) _____________;

  // 3. Declare a queue to store expected transactions
  axi_seq_item =============;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    exp_export = new("exp_export", this);
    act_export = new("act_export", this);
  endfunction

  // 4. Implement the write method for the expected input
  virtual function void write_expected(axi_seq_item tr);
    // Store the transaction
    =============.push_back(tr);
  endfunction

  // 5. Implement the write method for the actual input
  virtual function void write_actual(axi_seq_item tr);
    axi_seq_item exp_tr;

    if (=============.size() == 0) begin
      `uvm_error("SCB", "Received actual transaction but expected queue is empty!")
      return;
    end

    // Retrieve the expected transaction
    exp_tr = =============.pop_front();

    // 6. Compare the data
    if (============ != ============) begin
      `uvm_error("MISMATCH", "Data does not match!")
    end
  endfunction
endclass
```

---

## Task 3: Handling Out-of-Order Transactions

### Scenario:
You are testing an AXI interface where read responses can return out of order based on their AXI ID (e.g., ID 2 might return before ID 1).

### Question 4: Why would using a standard SystemVerilog queue (`[$]`) fail in this scenario?
- Your answer:

### Question 5: What data structure should you use instead, and how would you use the AXI ID with it?
- Your answer:
