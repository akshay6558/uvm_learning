# Concept 3: Driver Implementation

## What is a Driver?

A driver (`uvm_driver`) is a component responsible for receiving abstract `uvm_sequence_item` transactions from the sequencer and converting them into pin-level wiggles on the virtual interface.

### Key Points:
1. Extends `uvm_driver#(TRANSACTION_TYPE)`
2. It's a `uvm_component` (built in `build_phase`, persists in hierarchy).
3. Always pulls items from the sequencer, rather than the sequencer pushing them.

## Driver Core Loop

The core behavior of a driver is usually implemented in the `run_phase` as an infinite loop.

```systemverilog
task run_phase(uvm_phase phase);
  forever begin
    // 1. Get next item from sequencer
    seq_item_port.get_next_item(req);

    // 2. Drive the item to the DUT via virtual interface
    drive_item(req);

    // 3. Tell sequencer the item is done
    seq_item_port.item_done();
  end
endtask
```

## Key Methods in seq_item_port

### `get_next_item(req)`
- **Blocking**: Wait until an item is available from the sequencer.
- Unblocks the `start_item()` call in the sequence.
- Returns the handle to the transaction in `req`.

### `try_next_item(req)`
- **Non-blocking**: Checks if an item is available.
- If available, returns it in `req` and returns 1.
- If not available, returns 0 immediately.
- Useful when the driver needs to do background work (like driving idle cycles) when no items are pending.

### `item_done(rsp)`
- **Blocking**: Tells the sequencer that the driver has finished processing the current item.
- Unblocks the `finish_item()` call in the sequence.
- Can optionally pass back a response item `rsp`.

### `get(req)` / `peek(req)`
- Simpler, but generally `get_next_item` + `item_done` is preferred as it establishes a clearer handshake.

## Handling Responses

If the driver needs to send a response back to the sequence (e.g., read data returned from the DUT):

1. **Option A: Modify `req`**
   - Since `req` is passed by handle, you can modify its properties directly in the driver. The sequence will see these changes after `item_done()` is called.
   - Example: `req.rdata = vif.rdata; seq_item_port.item_done();`

2. **Option B: Send a separate `rsp` item**
   - Create a new `rsp` item.
   - Copy `req` ID to `rsp` ID (so the sequence knows which request this response belongs to).
   - Pass `rsp` to `item_done(rsp)` or use `seq_item_port.put_response(rsp)`.
   - The sequence uses `get_response(rsp)` to retrieve it.

```systemverilog
// Sending a separate response
task drive_item(my_item req);
  my_item rsp;
  // ... drive req ...
  $cast(rsp, req.clone());
  rsp.set_id_info(req); // Match transaction IDs
  rsp.rdata = vif.rdata; // Set response data
  seq_item_port.item_done(rsp); // Send response back
endtask
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
