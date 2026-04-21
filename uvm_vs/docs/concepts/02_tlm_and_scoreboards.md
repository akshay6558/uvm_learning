# Concept 2: TLM and Scoreboards

## What is TLM?

TLM stands for **Transaction Level Modeling**. It's a standard way for UVM components to communicate without knowing about each other.

### Key Concepts:
1. **Ports:** Send transactions (Broadcasters)
2. **Exports:** Provide implementation for ports (Receivers)
3. **FIFOs:** Queues that safely store transactions between ports and exports

## The `uvm_analysis_port`

The analysis port is a special kind of port used for broadcasting information.

- **One-to-Many:** One port can connect to many receivers (subscribers)
- **Non-blocking:** Writing to an analysis port never blocks
- **Common use:** Monitors broadcasting collected transactions to scoreboards and coverage collectors

```systemverilog
// In monitor
uvm_analysis_port #(axi_seq_item) ap;

// In build_phase
ap = new("ap", this);

// When data is ready
ap.write(transaction);
```

## The UVM Scoreboard

A scoreboard compares **expected** results (predictor) with **actual** results (DUT).

### Typical Structure:
1. Receives expected transactions from a reference model or master monitor.
2. Receives actual transactions from the DUT via a slave monitor.
3. Compares them to ensure the DUT behaved correctly.

### `uvm_tlm_analysis_fifo`

The safest way to build a scoreboard is using `uvm_tlm_analysis_fifo`. It acts as a buffer between the fast monitor (which writes non-blocking) and the comparison logic (which might need to block).

```systemverilog
uvm_tlm_analysis_fifo #(axi_seq_item) exp_fifo;
uvm_tlm_analysis_fifo #(axi_seq_item) act_fifo;

// In build_phase
exp_fifo = new("exp_fifo", this);
act_fifo = new("act_fifo", this);

// In run_phase
forever begin
  axi_seq_item exp_item, act_item;

  // get() blocks until an item is available
  exp_fifo.get(exp_item);
  act_fifo.get(act_item);

  // Compare exp_item vs act_item
  if (!exp_item.compare(act_item)) begin
    `uvm_error("SCB_FAIL", "Data mismatch!")
  end
end
```

## Functional Coverage (`uvm_subscriber`)

A `uvm_subscriber` is a component designed specifically to connect to an analysis port and observe transactions (usually for coverage).

It requires you to implement the `write()` function.

```systemverilog
class my_coverage extends uvm_subscriber #(axi_seq_item);

  covergroup cg;
    // Coverage bins
  endgroup

  // MUST implement write()
  virtual function void write(axi_seq_item t);
    // Sample coverage based on transaction 't'
    cg.sample();
  endfunction

endclass
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
