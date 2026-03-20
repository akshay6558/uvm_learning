# Concept 2: Monitor Implementation

## What is a UVM Monitor?

A UVM Monitor is a component responsible for passively observing a bus or interface and converting the signal-level activity back into transaction-level objects (`uvm_sequence_item`).

### Key Characteristics:
1. **Passive:** Monitors NEVER drive signals. They only read them.
2. **Analysis Port:** Monitors send the collected transactions to other components (like scoreboards or coverage collectors) using a `uvm_analysis_port`.
3. **Continuous Operation:** The `run_phase` of a monitor usually contains an infinite `forever` loop that constantly watches the bus.

## Active vs. Passive Agents

Agents instantiate monitors, but the agent's configuration determines if it also instantiates a driver and sequencer.

*   **Active Agent (`UVM_ACTIVE`):** Contains a Sequencer, a Driver, and a Monitor. It actively drives stimulus onto the bus AND monitors the results.
*   **Passive Agent (`UVM_PASSIVE`):** Contains ONLY a Monitor. It is used when another component (like a different master or the DUT itself) is driving the bus, and we only need to observe the activity.

## Anatomy of a Monitor

```systemverilog
class my_monitor extends uvm_monitor;
  `uvm_component_utils(my_monitor)

  // Virtual interface to access bus signals
  virtual my_if vif;

  // Analysis port to broadcast transactions
  uvm_analysis_port #(my_transaction) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    ap = new("ap", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    my_transaction tr;
    forever begin
      // 1. Wait for start of transaction
      @(posedge vif.clk iff vif.valid === 1'b1);

      // 2. Sample signals
      tr = my_transaction::type_id::create("tr");
      tr.addr = vif.addr;
      tr.data = vif.data;

      // 3. Broadcast the transaction
      ap.write(tr);
    end
  endtask
endclass
```

## TLM Communication: Analysis Ports

Monitors communicate with the rest of the verification environment using Transaction Level Modeling (TLM).

*   `uvm_analysis_port`: The broadcaster. It has a `write()` method.
*   The `write()` method is **void** and **non-blocking**. The monitor broadcasts the transaction and immediately continues observing the bus without waiting for the receiver.
*   One analysis port can be connected to zero, one, or multiple subscribers (like scoreboards or coverage collectors). If nothing is connected, the `write()` call safely does nothing.

## Best Practices

1.  **Protocol Rules:** The monitor must rigorously adhere to the protocol's timing and handshake rules to accurately capture transactions.
2.  **Coverage:** Monitors are often paired with functional coverage collectors. The analysis port feeds the sampled transactions directly into the coverage groups.
3.  **Cloning:** Be careful when writing transactions to an analysis port. If the receiver might modify the transaction or hold onto it, it's often safer to send a clone: `ap.write(tr.clone());` or ensure the receiver creates a copy.

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.