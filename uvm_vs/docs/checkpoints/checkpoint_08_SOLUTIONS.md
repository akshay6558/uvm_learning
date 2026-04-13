# Checkpoint 8 Solutions: Driver Implementation

## Task 1: Driver Basics

### Question 1: What is the primary job of a `uvm_driver`?
**Answer:** To translate abstract `uvm_sequence_item` transactions from the sequencer into pin-level wiggles on the virtual interface.

### Question 2: In a typical driver, which phase contains the main operational loop?
**Answer:** The `run_phase` (a task-based phase).

## Task 2: Driver Methods

### Question 1: What is the difference between `get_next_item(req)` and `try_next_item(req)`?
**Answer:** `get_next_item` is blocking and will wait indefinitely until an item is available. `try_next_item` is non-blocking; it checks if an item is available, returns it if it is, and returns immediately if it isn't.

### Question 2: Why must `item_done()` be called in the driver? What happens if you forget it?
**Answer:** `item_done()` signals the sequencer that the current transaction is finished. This unblocks the `finish_item()` call in the sequence. If you forget it, the sequence will hang forever at `finish_item()`, and the simulation will stall.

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
      seq_item_port.get_next_item(req);

      // 2. Drive the transaction
      // (Assume drive_tx is a task that toggles virtual interface pins)
      drive_tx(req);

      // 3. Indicate completion to the sequencer
      seq_item_port.item_done();
    end
  endtask
endclass
```

## Task 4: Responses

### Question 1: What method should you call on the response item so the sequencer can match it back to the original request?
**Answer:** `rsp.set_id_info(req);`

### Question 2: If you pass `rsp` to `item_done(rsp)`, what method must the sequence call to retrieve that response?
**Answer:** `get_response(rsp);`
