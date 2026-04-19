# Checkpoint 7: Scoreboards

## Task 1: Understanding Scoreboards

### Question 1: What is the main purpose of a scoreboard?
- Your answer:

### Question 2: Fill in the blank: Monitors send data using `___________`, and Scoreboards receive data using `___________`.
- Your answer:

### Question 3: Why do we use `uvm_analysis_imp_decl` macros?
- Your answer:

---

## Task 2: Implementing a Reference Model

### Requirement:
You are building a scoreboard for a basic memory interface. The transactions have `addr` (32-bit), `data` (32-bit), and `is_write` (1-bit).

```systemverilog
class mem_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(mem_scoreboard)

  // TODO 1: Declare the reference model (associative array)


  `uvm_analysis_imp_decl(_mon)
  uvm_analysis_imp_mon #(mem_item, mem_scoreboard) mon_export;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    mon_export = new("mon_export", this);
  endfunction

  virtual function void write_mon(mem_item item);
    if (item.is_write) begin
      // TODO 2: Update the reference model on a write

    end else begin
      // TODO 3: Check the read data against the reference model

    end
  endfunction
endclass
```

---

## Task 3: Error Reporting

### Question 4: How should a scoreboard report a mismatch between expected and actual data? Provide a code snippet.
- Your answer:
