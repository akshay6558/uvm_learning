# Concept 2: TLM Communication

## What is TLM?

Transaction Level Modeling (TLM) in UVM provides a standard way for components to communicate using transactions (objects) rather than physical pins.

### Key TLM Interfaces in UVM:

1. **Analysis Ports (`uvm_analysis_port`)**
   - Used to *broadcast* a transaction.
   - Can be connected to zero, one, or many receivers.
   - Commonly used in Monitors to send observed transactions out.

2. **Analysis Exports (`uvm_analysis_export` & `uvm_analysis_imp`)**
   - Used to *receive* a transaction.
   - Requires the component to implement a `write()` method.
   - Commonly used in Scoreboards and Coverage collectors.

## How it Connects

In the `connect_phase` of the Environment or Agent:

```systemverilog
// Syntax: sender.port.connect(receiver.export);
my_agent.monitor.ap.connect(my_scoreboard.expected_export);
```

## The Write Method

When a Monitor calls `ap.write(txn)`, it immediately triggers the `write()` function inside every connected receiver.

```systemverilog
// Inside Scoreboard
virtual function void write(my_transaction t);
  // Process the transaction 't'
  `uvm_info("SCB", $sformatf("Received: %s", t.convert2string()), UVM_MEDIUM)
endfunction
```

## Why TLM?
- **Decoupling:** The Monitor doesn't need to know if a Scoreboard exists.
- **Performance:** Passing handles (pointers) is faster than toggling bits.
- **Reusability:** Components can be swapped easily if they use standard TLM ports.
