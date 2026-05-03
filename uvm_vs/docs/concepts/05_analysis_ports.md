# Concept 5: Analysis Ports and Monitors

## What is a uvm_monitor?

A `uvm_monitor` is a passive component that observes activity on the interface and converts signal-level activity into transaction-level objects (like `uvm_sequence_item`).

### Key Differences from uvm_driver:
- **Driver:** Active. Pulls items from the sequencer and drives them onto the interface.
- **Monitor:** Passive. Only samples signals; never drives them.

## What is a uvm_analysis_port?

A `uvm_analysis_port` is a specialized TLM (Transaction Level Modeling) port used for **broadcasting** transactions to zero or more subscribers (like scoreboards or coverage collectors).

### Why Analysis Ports?
- Decouples the monitor from the components that process the data.
- The monitor doesn't need to know who is listening, or if anyone is listening at all.
- Allows multiple components (e.g., Scoreboard AND Coverage Collector) to receive the same transaction independently.

## Using an Analysis Port

1. **Declare:**
   ```systemverilog
   uvm_analysis_port#(my_transaction) ap;
   ```
2. **Create (in build_phase):**
   ```systemverilog
   ap = new("ap", this);
   ```
3. **Write (in run_phase):**
   ```systemverilog
   ap.write(transaction_to_broadcast);
   ```

## Passive vs Active Agents
An agent typically contains a driver, sequencer, and monitor.
- **Active Agent:** Driver and Sequencer are created and connected. Used when you need to stimulate the interface.
- **Passive Agent:** Only the Monitor is created. Used when you only need to observe the interface (e.g., on the output side of a DUT).