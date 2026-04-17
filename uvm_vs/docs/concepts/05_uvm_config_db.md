# 05. UVM Configuration Database (`uvm_config_db`) & Agent Components

The `uvm_config_db` is a highly typed, name-based repository used to store and retrieve configuration information across the UVM component hierarchy.

## 🗄️ uvm_config_db Overview

It uses a hierarchical string-based path to set and get values, allowing higher-level components (like tests) to configure lower-level components (like drivers or monitors) without direct handles.

### Common Uses:
1. **Passing Virtual Interfaces:** The testbench top sets the interface, and the driver/monitor gets it.
2. **Passing Configuration Objects:** Passing an `agent_config` object that dictates whether an agent is active or passive.

```systemverilog
// In TB Top (Setting)
uvm_config_db#(virtual axi_if)::set(null, "*", "vif", axi_intf);

// In Driver (Getting)
if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
  `uvm_fatal("NOVIF", "Virtual interface not found!")
```

## 🧩 Agent Components

An Agent encapsulates the components needed to interact with a specific interface.

### Active vs. Passive Agents
- **Active:** Contains a Sequencer, Driver, and Monitor. It drives stimulus into the DUT.
- **Passive:** Contains ONLY a Monitor. It observes the interface but does not drive it.

### Core Components:
1. **Monitor:** Passively observes pin-level activity, converts it to transaction objects, and broadcasts them via analysis ports to scoreboards or coverage collectors.
2. **Sequencer:** Acts as an arbiter, routing transaction requests from sequences to the driver.
3. **Driver:** Receives transactions from the sequencer and wiggles the physical pins on the virtual interface to execute the transaction.

## 🏗️ UVM Component Component Diagram

```mermaid
graph TD
    subgraph Env [UVM Environment]
        subgraph ActiveAgent [Active Agent]
            S[Sequencer] -->|Transactions| D[Driver]
            M_Act[Monitor]
        end

        subgraph PassiveAgent [Passive Agent]
            M_Pass[Monitor]
        end
    end

    subgraph ConfigDB [uvm_config_db]
        DB[(Configuration Data<br/>Virtual Interfaces)]
    end

    ConfigDB -.-> |Gets Interface| D
    ConfigDB -.-> |Gets Interface| M_Act
    ConfigDB -.-> |Gets Interface| M_Pass

    D -->|Drives Signals| DUT[Design Under Test]
    DUT -->|Observed Signals| M_Act
    DUT -->|Observed Signals| M_Pass
```
