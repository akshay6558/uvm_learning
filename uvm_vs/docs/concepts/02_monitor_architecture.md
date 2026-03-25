# Concept 2: Monitor Architecture

## Role of the Monitor

The `uvm_monitor` sits inside an agent and observes pin-level activity on the virtual interface. It never drives signals (unlike the driver). Instead, its job is to reconstruct transaction-level objects (`uvm_sequence_item`) from the pin wiggles and broadcast them to the rest of the verification environment using a TLM analysis port.

```mermaid
graph TD
    A[DUT Signals] -->|Passive Observation| B(UVM Monitor)
    B -->|Convert Pins to Objects| C[axi_seq_item]
    C -->|Broadcast via Analysis Port| D[Scoreboard]
    C -->|Broadcast via Analysis Port| E[Coverage Subscriber]
```

## Key Responsibilities

1. **Passive Observation:** Only reads from the virtual interface (`vif`). Never writes to it.
2. **Protocol Checking:** Can check for illegal signal combinations (e.g., AXI protocol violations like `WVALID` dropping before `WREADY`).
3. **Transaction Assembly:** Waits for handshakes (e.g., `VALID` and `READY`), samples the data signals, and builds a `uvm_sequence_item`.
4. **Broadcasting:** Uses `uvm_analysis_port::write(item)` to send the assembled transaction to any connected components (scoreboards, coverage collectors).

## UVM Analysis Ports (TLM)

UVM uses Transaction Level Modeling (TLM) to pass data between components. The most common type for analysis is the **Analysis Port**.

Think of an Analysis Port as a radio broadcast tower:
- It broadcasts transactions (`write(item)`).
- It doesn't care if 0, 1, or 100 components are listening.
- It is non-blocking (the monitor doesn't wait for the scoreboard to finish processing).

```systemverilog
// Declaration in the Monitor
uvm_analysis_port #(axi_seq_item) ap;

// Instantiation in build_phase
ap = new("ap", this);

// Usage in run_phase (after assembling the transaction)
ap.write(txn);
```

## Monitor Loop

The monitor usually runs an infinite loop in its `run_phase`, waiting for valid transactions on the interface.

```mermaid
sequenceDiagram
    participant VIF as Virtual Interface
    participant MON as UVM Monitor
    participant AP as Analysis Port

    loop Every Clock Cycle
        MON->>VIF: Check signals
        opt if Handshake (VALID & READY)
            MON->>MON: Create new axi_seq_item
            MON->>MON: Copy VIF signals to item properties
            MON->>AP: write(item)
        end
    end
```
