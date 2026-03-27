# Concept 3: TLM FIFOs

## What are TLM Analysis FIFOs?

A `uvm_tlm_analysis_fifo` is a UVM component that acts as a buffer between an analysis port (the sender) and an endpoint (the receiver, typically a scoreboard).

### Why use a FIFO?
- **Decoupling:** Monitors often sample transactions at speeds unrelated to the scoreboard's checking logic. By placing a FIFO in between, the monitor can simply push (`write`) transactions and move on, without waiting for the scoreboard to process them.
- **Buffering:** If multiple transactions arrive quickly, the FIFO holds them in order until the scoreboard is ready to extract (`get`) them.
- **Multiple Writers, One Reader:** You can connect multiple `uvm_analysis_port`s into a single `uvm_tlm_analysis_fifo` export if necessary (though usually they are 1-to-1).

## Key Methods

A `uvm_tlm_analysis_fifo` has both an analysis export (to receive `write()` calls) and standard blocking/non-blocking get interfaces.

### `write(t)`
- Called by the analysis port connected to the FIFO's `analysis_export`.
- Places the transaction `t` into the back of the queue.

### `get(t)`
- Blocking call.
- Waits until a transaction is available in the FIFO.
- Removes the transaction from the front of the queue and copies it to `t`.

### `try_get(t)`
- Non-blocking call.
- Returns immediately.
- If a transaction is available, it copies it to `t` and returns 1. If not, it returns 0.

### `peek(t)`
- Blocking call.
- Reads the transaction at the front of the queue into `t`, but *does not* remove it from the FIFO.

## Connection Architecture

```
                 Agent Monitor                        Scoreboard
                 +-------------+                      +-----------------------+
                 |             |                      |                       |
                 | analysis_   |      write()         | uvm_tlm_analysis_fifo |
                 | port      --+--------------------->+---analysis_export     |
                 |             |                      |                       |
                 +-------------+                      |      get()            |
                                                      |                       |
                                                      +-----------------------+
```

## How to instantiate and connect

**In the Scoreboard:**
```systemverilog
class my_scb extends uvm_scoreboard;
  // Instantiate FIFO
  uvm_tlm_analysis_fifo #(my_transaction) in_fifo;

  function void build_phase(uvm_phase phase);
    // Create FIFO
    in_fifo = new("in_fifo", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_transaction t;
    forever begin
      // Blocks until transaction arrives
      in_fifo.get(t);
      // Process t...
    end
  endtask
endclass
```

**In the Environment:**
```systemverilog
class my_env extends uvm_env;
  my_agent  agent;
  my_scb    scb;

  function void connect_phase(uvm_phase phase);
    // Connect monitor's analysis_port to scoreboard's fifo's analysis_export
    agent.monitor.ap.connect(scb.in_fifo.analysis_export);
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
