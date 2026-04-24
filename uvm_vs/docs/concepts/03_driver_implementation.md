# Concept 3: Driver Implementation

## What is a Driver?

The driver (`uvm_driver`) translates high-level sequence items (transactions) into pin-level wiggles on a physical interface.

### Key Points:
1. Extends `uvm_driver#(TRANSACTION_TYPE)`.
2. It is a `uvm_component`.
3. Contains a `seq_item_port` (built-in) which is connected to the sequencer.
4. Uses a `virtual interface` to drive the actual signals to the DUT.

## Standard Driver Loop:

Usually implemented in the `run_phase()` using a `forever` loop:

```systemverilog
task run_phase(uvm_phase phase);
  forever begin
    // 1. Get transaction from sequencer
    seq_item_port.get_next_item(req);

    // 2. Drive transaction to bus
    drive_item(req);

    // 3. Optional: Send response back
    // (See Concept 4: Response Handling)

    // 4. Tell sequencer we are done
    seq_item_port.item_done();
  end
endtask
```

## Non-Blocking Approach:

Instead of `get_next_item()`, which blocks until an item is available, you can use `try_next_item()`. This is useful if the driver needs to constantly drive idle cycles or monitor the bus when no transaction is active.

```systemverilog
seq_item_port.try_next_item(req);
if (req != null) begin
  drive_item(req);
  seq_item_port.item_done();
end else begin
  drive_idle();
end
```

## Notes Section:

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
