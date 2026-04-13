# Concept 2: Sequencer Architecture

## What is a Sequencer?

A sequencer (`uvm_sequencer`) is a UVM component that acts as a router/arbitrator between sequences and drivers.

### Key Points:
1. Extends `uvm_sequencer#(TRANSACTION_TYPE)`
2. It's a `uvm_component` (built in `build_phase`, persists in hierarchy)
3. Connects to the driver via TLM ports (specifically `seq_item_export` in sequencer connected to `seq_item_port` in driver)
4. Contains arbitration logic to decide which sequence gets to send an item if multiple sequences are running

## m_sequencer vs p_sequencer

### `m_sequencer`
- Built-in variable in `uvm_sequence_item` (and thus `uvm_sequence`).
- Type is `uvm_sequencer_base` (generic).
- Always points to the sequencer the sequence is currently running on.
- Since it's a base type, you cannot access custom properties of your specific sequencer without casting.

### `p_sequencer`
- Short for "physical sequencer" (or specific sequencer).
- A strongly-typed handle to your specific sequencer.
- Created using the macro ``uvm_declare_p_sequencer(my_sequencer_type)`.
- Allows the sequence to access custom variables, config objects, or virtual interfaces that might be stored inside the sequencer component.

## Sequencer Arbitration

When multiple sequences call `start_item()` on the same sequencer simultaneously, the sequencer uses arbitration to decide who goes first.

By default, UVM uses **FIFO arbitration** (`UVM_SEQ_ARB_FIFO`), meaning the first sequence to call `start_item()` gets the grant.

Other common algorithms:
- `UVM_SEQ_ARB_WEIGHTED`: Based on weights assigned to sequences.
- `UVM_SEQ_ARB_RANDOM`: Completely random selection.
- `UVM_SEQ_ARB_STRICT_FIFO`: Highest priority first, FIFO for equal priorities.

## Connection to Driver

```systemverilog
// In Agent's connect_phase:
driver.seq_item_port.connect(sequencer.seq_item_export);
```

The sequencer exposes a `seq_item_export` which provides the implementation for the methods the driver will call (`get_next_item`, `item_done`, etc).

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
