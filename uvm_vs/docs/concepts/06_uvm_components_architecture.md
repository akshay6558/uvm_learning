# Concept 6: UVM Components & Architecture

## The Agent
The Agent is the workhorse of UVM, encapsulating the components responsible for driving and monitoring a specific interface. An Agent typically contains a Driver, Sequencer, and Monitor.

### Active vs Passive Agents
- **Active:** Has Driver, Sequencer, and Monitor. Drives traffic onto the interface.
- **Passive:** Has Monitor only. Observes traffic on the interface (used for checks/coverage without interfering).

```mermaid
graph TD
    A(Agent) --> M(Monitor)
    A --> S(Sequencer)
    A --> D(Driver)
    S -.->|TLM Port| D
```

## The Driver
The Driver retrieves sequence items from the Sequencer and drives them onto the physical interface via a virtual interface handle. It acts as a bridge between the transaction level (TLM) and pin level.

```systemverilog
class my_driver extends uvm_driver#(my_item);
  virtual my_if vif;
  // build_phase -> get vif from config_db

  task run_phase(uvm_phase phase);
    forever begin
      seq_item_port.get_next_item(req); // Get item from sequencer
      drive_item(req);                 // Drive to interface
      seq_item_port.item_done();        // Tell sequencer it's done
    end
  endtask
  // ...
endclass
```

## The Sequencer
The Sequencer routes generated transactions (sequence items) from Sequences to the Driver. It manages the queue of items and handles driver requests.

```systemverilog
class my_sequencer extends uvm_sequencer#(my_item);
  // Typically just a typedef or empty class extending uvm_sequencer
endclass
```

## The Monitor
The Monitor observes the physical interface and reconstructs transactions to send out via analysis ports to scoreboards, coverage collectors, etc. It does not drive signals.

```systemverilog
class my_monitor extends uvm_monitor;
  virtual my_if vif;
  uvm_analysis_port#(my_item) ap; // Sends items out

  function void build_phase(uvm_phase phase);
    // ... config_db get vif
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
      my_item item = my_item::type_id::create("item");
      // observe pins, build item
      ap.write(item); // Broadcast item
    end
  endtask
endclass
```
