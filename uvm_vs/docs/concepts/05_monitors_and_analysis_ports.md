# Concept 5: Monitors and Analysis Ports

## What is a Monitor?

A **Monitor** is a passive component in the UVM testbench. Its job is to observe the signals on the interface and convert them back into transaction objects.

### Key Points:
1. Extends `uvm_monitor`.
2. Connects to the virtual interface but **never drives signals**.
3. Reconstructs transaction objects from pin wiggles.
4. Uses an **analysis port** to broadcast these transactions to other components (like Scoreboards or Coverage collectors).

## What is an Analysis Port?

An `uvm_analysis_port` is a specialized TLM (Transaction Level Modeling) port used for **broadcasting** transactions.

### Key Points:
1. **Fire and Forget:** When the monitor calls `write(txn)`, it doesn't wait for a response.
2. **One-to-Many:** An analysis port can be connected to zero, one, or multiple components.
3. If nothing is connected to it, the transaction is safely ignored.

## Instantiating and Using an Analysis Port:

```systemverilog
class my_monitor extends uvm_monitor;

  // 1. Declare the port
  uvm_analysis_port #(my_seq_item) ap;

  // ...

  function void build_phase(uvm_phase phase);
    // 2. Instantiate the port
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_seq_item txn;
    forever begin
      // ... (Wait and sample signals to fill 'txn') ...

      // 3. Broadcast the transaction
      ap.write(txn);
    end
  endtask
endclass
```

## Active vs Passive Components

- **Active Agents:** Have a Sequencer, Driver, and Monitor. They actively drive stimulus onto the interface.
- **Passive Agents:** Have ONLY a Monitor. They just sit back and observe what is happening on the interface.

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
