# Concept 2: Sequencer Architecture

## What is a Sequencer?

A sequencer (`uvm_sequencer`) acts as the routing mechanism or arbiter between sequences (which generate transactions) and the driver (which executes them on the bus).

### Key Points:
1. Extends `uvm_sequencer#(TRANSACTION_TYPE)`.
2. It is a `uvm_component`, so it exists persistently in the testbench hierarchy and has standard UVM phases.
3. Provides a conduit (using TLM) called `seq_item_export` which connects to the driver's `seq_item_port`.

## Sequencer's Role in the Handshake:

The core mechanism between a sequence, sequencer, and driver is the TLM pull-based handshake.
- The **sequence** requests to send an item (`start_item()`).
- The **driver** asks for an item (`get_next_item()`).
- The **sequencer** waits until both sides are ready, arbitrates if multiple sequences are trying to send items, and grants permission.
- The **sequence** sends the item (`finish_item()`).
- The **driver** executes the item on the bus.
- The **driver** tells the sequencer it is done (`item_done()`).

## Virtual Sequencer

A virtual sequencer is a special type of sequencer that doesn't directly connect to a driver.
Instead, it holds handles to multiple standard sequencers and is used by virtual sequences to coordinate traffic across multiple interfaces.

## Notes Section:

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
