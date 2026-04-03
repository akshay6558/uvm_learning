# Concept 3: Monitor Architecture

## What is a Monitor?

A Monitor is a passive UVM component responsible for observing activity on a bus (via a virtual interface) and converting those signal-level transitions back into transaction-level objects (`uvm_sequence_item`).

## Key Responsibilities

1. **Observe:** It only *looks* at signals; it never drives them.
2. **Assemble:** It collects signal changes over time and packs them into a single transaction object.
3. **Broadcast:** It sends the assembled transaction out through a TLM analysis port.
4. **Check (Optional):** It can perform protocol-level checks (e.g., "did AWREADY assert within 5 cycles of AWVALID?").

## Active vs. Passive Agents

An Agent is a container that holds a Sequencer, Driver, and Monitor.

*   **Active Agent (`UVM_ACTIVE`):** Contains Sequencer, Driver, AND Monitor. Used when the testbench needs to *drive* stimulus into the DUT.
*   **Passive Agent (`UVM_PASSIVE`):** Contains ONLY a Monitor. Used when the testbench only needs to *observe* a bus (e.g., to monitor the output of the DUT).

The Monitor itself is *always* passive. It is exactly the same code whether it's in an active or passive agent.

## Typical Monitor Structure

```systemverilog
class my_monitor extends uvm_monitor;
  `uvm_component_utils(my_monitor)

  // 1. The virtual interface to observe signals
  virtual my_if vif;

  // 2. The TLM analysis port to broadcast transactions
  uvm_analysis_port#(my_transaction) item_collected_port;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // 3. Create the analysis port
    item_collected_port = new("item_collected_port", this);
    // 4. Get the virtual interface
    if(!uvm_config_db#(virtual my_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "Virtual interface not found!")
  endfunction

  task run_phase(uvm_phase phase);
    my_transaction tr;
    forever begin
      // 5. Wait for start of transaction
      // 6. Collect data cycle by cycle into 'tr'
      // 7. Write transaction to port
      item_collected_port.write(tr);
    end
  endtask
endclass
```

## Handling AXI specific challenges in Monitors

AXI has independent channels (Write Address, Write Data, Write Response, Read Address, Read Data). A transaction isn't truly complete until all relevant channels have finished.

A robust AXI monitor often needs to run parallel threads (`fork...join_none` or `fork...join_any`) to monitor these independent channels concurrently, and then assemble the pieces into a single complete transaction object when the response arrives.

For our simplified foundation phase, we might monitor them somewhat sequentially or assume ordered, non-overlapping transactions, but industrial monitors are highly parallel.

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
