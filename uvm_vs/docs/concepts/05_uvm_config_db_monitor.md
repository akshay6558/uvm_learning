# Concept: UVM Config DB, Monitors, and Agents

## The `uvm_config_db`
The config DB is a type-safe database used to configure UVM components. It replaces hierarchical cross-module references and is heavily used to pass virtual interfaces from the top module down to drivers and monitors.

### Visualizing the Config DB Mechanism

```mermaid
graph TD
    Top[Top Module (tb_top)] -->|set: axi_if| DB[(uvm_config_db)]
    DB -->|get: axi_if| Agent[AXI Agent]
    Agent -->|pass handle| Driver[AXI Driver]
    Agent -->|pass handle| Monitor[AXI Monitor]
```

## Agents
An agent encapsulates the Sequencer, Driver, and Monitor for a specific interface (e.g., AXI).

- **Active Agent**: Generates stimulus. Instantiates Sequencer, Driver, and Monitor. (`is_active = UVM_ACTIVE`)
- **Passive Agent**: Only observes. Instantiates ONLY the Monitor. (`is_active = UVM_PASSIVE`)

```mermaid
classDiagram
    class uvm_agent {
        +uvm_active_passive_enum is_active
    }
    class axi_agent {
        +axi_driver drv
        +axi_sequencer sqr
        +axi_monitor mon
        +build_phase()
        +connect_phase()
    }
    uvm_agent <|-- axi_agent
```

## Monitors
The monitor is purely passive. It observes the physical pins on the virtual interface, constructs transactions (`uvm_sequence_item`), and broadcasts them to the testbench (usually a Scoreboard or Coverage collector) via Analysis Ports.

```systemverilog
class axi_monitor extends uvm_monitor;
  uvm_analysis_port #(axi_seq_item) ap;
  virtual axi_if vif;

  // Continuous observation loop
  task run_phase(uvm_phase phase);
    forever begin
      @(posedge vif.clk);
      if (vif.valid && vif.ready) begin
        // Collect data
        ap.write(item); // Broadcast
      end
    end
  endtask
endclass
```
