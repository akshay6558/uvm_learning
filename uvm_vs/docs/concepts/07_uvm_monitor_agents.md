# UVM Monitors and Agents

## 1. The Agent

An Agent is a container class (`uvm_agent`) that encapsulates the Sequencer, Driver, and Monitor for a specific protocol (like AXI, APB, etc.).

### Active vs. Passive Agents

- **Active Agent:** Drives stimulus to the DUT. It contains a Sequencer, a Driver, and a Monitor.
- **Passive Agent:** Only observes activity on the bus. It contains *only* a Monitor. Used for checking, coverage, or when another master is driving the bus.

```mermaid
graph TD
    subgraph Active Agent
        S[Sequencer] -->|Transactions| D[Driver]
        D <-->|Pin Wiggle| VIF1((Virtual Interface))
        M1[Monitor] <-->|Observe| VIF1
    end

    subgraph Passive Agent
        M2[Monitor] <-->|Observe| VIF2((Virtual Interface))
    end
```

## 2. The Monitor

The Monitor is a passive component. Its **only** job is to observe pin-level activity on the virtual interface, convert that activity back into higher-level transaction objects (`uvm_sequence_item`), and broadcast those objects out to the rest of the testbench (like Scoreboards or Coverage Collectors).

**Rules for Monitors:**
1. **Never** drive signals on the virtual interface. Monitors only sample.
2. Broadcast transactions using a `uvm_analysis_port`.

### Analysis Ports
Analysis ports implement a publish-subscribe (observer) pattern. A monitor `writes()` to the port, and any connected component (scoreboard) receives the transaction.

```mermaid
graph LR
    M[Monitor] -->|write(txn)| AP((Analysis Port))
    AP -->|txn| SB[Scoreboard]
    AP -->|txn| Cov[Coverage Collector]
```

```systemverilog
class my_monitor extends uvm_monitor;
  uvm_analysis_port#(my_transaction) ap;
  virtual my_if vif;

  function void build_phase(uvm_phase phase);
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_transaction txn;
    forever begin
      // 1. Wait for start of transaction on interface
      // 2. Collect data from interface pins
      txn = new();
      // ... populate txn fields ...
      // 3. Broadcast to testbench
      ap.write(txn);
    end
  endtask
endclass
```
