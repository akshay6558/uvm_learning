# Checkpoint 8: Driver Implementation

## Task 1: Driver Basics

### Question 1: What is the primary job of a `uvm_driver`?
- Your answer:

### Question 2: In a typical driver, which phase contains the main operational loop?
- Your answer:

## Task 2: Driver Methods

### Question 1: What is the difference between `get_next_item(req)` and `try_next_item(req)`?
- Your answer:

### Question 2: Why must `item_done()` be called in the driver? What happens if you forget it?
- Your answer:

## Task 3: Implementation Practice

Fill in the blanks in this basic driver template:

```systemverilog
class my_driver extends uvm_driver#(my_item);
  `uvm_component_utils(my_driver)

  virtual my_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
      // 1. Get the next transaction from the sequencer
      // YOUR CODE:


      // 2. Drive the transaction
      // (Assume drive_tx is a task that toggles virtual interface pins)
      drive_tx(req);

      // 3. Indicate completion to the sequencer
      // YOUR CODE:

    end
  endtask
endclass
```

## Task 4: Responses

### Question 1: What method should you call on the response item so the sequencer can match it back to the original request?
- Your answer:

### Question 2: If you pass `rsp` to `item_done(rsp)`, what method must the sequence call to retrieve that response?
- Your answer:
