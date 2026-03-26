# Concept 5: TLM (Transaction Level Modeling) Ports

## What is TLM?

Transaction Level Modeling (TLM) in UVM provides standard mechanisms for components to communicate using transactions (like `uvm_sequence_item`), rather than toggling individual pins or signals on an interface.

This is crucial for verification because it separates **what** data is moving from **how** it is transported.

## Analysis Ports vs Standard Ports

UVM has two main categories of TLM communication:

1. **Standard Ports (Blocking/Non-blocking):**
   - Used for **request-response** communication.
   - Example: Sequencer to Driver (`seq_item_port`).
   - Often 1-to-1 connection.

2. **Analysis Ports:**
   - Used for **broadcast** communication.
   - Example: Monitor to Scoreboard/Coverage collectors.
   - Can be 1-to-many (or 1-to-0 if nobody is listening).
   - *Strictly non-blocking.* The sender broadcasts and moves on.

## Key TLM Analysis Components

### 1. `uvm_analysis_port`
- **Role:** The Sender (Broadcaster).
- **Location:** Typically inside a Monitor.
- **Action:** Calls `.write(transaction)`.
- **Declaration:**
  ```systemverilog
  uvm_analysis_port #(axi_seq_item) ap;
  // In build_phase: ap = new("ap", this);
  ```

### 2. `uvm_analysis_export`
- **Role:** The Receiver Interface.
- **Location:** Typically on the boundary of a component receiving data (like a Scoreboard or Subscriber).
- **Action:** Requires implementation of a `write()` function.

### 3. `uvm_tlm_analysis_fifo`
- **Role:** The Buffer.
- **Location:** Inside components like Scoreboards that need to store transactions until they are ready to process them.
- **Action:** Provides an export that automatically implements the `write()` function to put items in the FIFO. You then use `.get()` to pull items out.
- **Declaration:**
  ```systemverilog
  uvm_tlm_analysis_fifo #(axi_seq_item) expected_fifo;
  // In build_phase: expected_fifo = new("expected_fifo", this);
  ```

## Connecting Components

Connections always happen in the **`connect_phase`** of a parent component (usually the Environment).

**Syntax:** `sender.port.connect(receiver.export);`

**Example:**
```systemverilog
// Inside axi_env.sv connect_phase:
monitor.ap.connect(scoreboard.actual_fifo.analysis_export);
```

## The TLM Flow (Monitor to Scoreboard)

1. **Monitor:** Observes bus signals, creates `axi_seq_item`, fills it with observed data.
2. **Monitor:** Calls `ap.write(item)`.
3. **Connection:** Data travels from `ap` to the connected export (e.g., a FIFO in the scoreboard).
4. **FIFO:** Automatically stores the item.
5. **Scoreboard:** In a separate thread, calls `fifo.get(item)` to retrieve the stored data for comparison.

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
