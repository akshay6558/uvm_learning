# Concept 1: Sequence Basics

## What is a Sequence?

A sequence is a **container for transaction generation logic**.

### Key Points:
1. Extends `uvm_sequence#(TRANSACTION_TYPE)`
2. Contains `body()` task - main logic
3. Can have `pre_body()` and `post_body()` tasks
4. Is a `uvm_object`, not `uvm_component`

## Why uvm_object vs uvm_component?

| uvm_sequence (object) | uvm_component |
|-----------------------|---------------|
| Created on-the-fly    | Built in build_phase |
| No phase callbacks    | Has phase callbacks |
| Lightweight           | Persistent in testbench |
| Parameterized by item | Fixed in hierarchy |

## Sequence Lifecycle:

```
1. Create:    seq = my_seq::type_id::create("seq")
2. Configure: seq.num_trans = 100
3. Start:     seq.start(m_sequencer)
4. Run:       body() executes
5. Finish:    Returns to caller
```

## Key Methods:

### `start_item(req)`
- Requests permission from sequencer
- Blocks until driver is ready
- Must be paired with `finish_item()`

### `finish_item(req)`
- Sends item to driver via sequencer
- Blocks until driver calls `item_done()`

### `get_response(rsp)`
- Waits for driver to send response
- Optional - only if you need feedback

## Example Flow:

```systemverilog
task body();
  req = axi_item::type_id::create("req");
  
  start_item(req);           // Ask sequencer for grant
  assert(req.randomize());   // Generate random values
  finish_item(req);          // Send to driver
  
  get_response(rsp);         // Wait for response (optional)
endtask
```

## Notes Section (Fill as you learn):

### Questions I had:
1. 

### Ah-ha moments:
1.

### Things to remember:
1.
