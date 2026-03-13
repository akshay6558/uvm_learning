# Concept 2: Monitor Architecture

## 1. What is a UVM Monitor?
A UVM monitor is a passive component in the verification environment. Its sole purpose is to observe signals on the physical interface and convert them into transaction-level objects (`uvm_sequence_item`).

## 2. Key Rules of a Monitor
- **NEVER Drive Signals:** A monitor must never alter the state of the interface. It only reads (`wait`, `@posedge`, `==`).
- **Always Active:** It usually runs forever in the `run_phase()`.
- **Broadcasts Data:** It uses an `uvm_analysis_port` to broadcast captured transactions to other components (like scoreboards or coverage collectors) that are interested in what happened on the bus.

## 3. Analysis Ports vs TLM Ports
- Standard TLM ports (`uvm_put_port`, `uvm_get_port`) require exactly one sender and one receiver.
- An `uvm_analysis_port` allows one sender to broadcast to **zero, one, or many** receivers. This is perfect for monitors, as sometimes you want a scoreboard, a coverage collector, and a logger all listening to the same monitor.

## 4. Typical Monitor Flow
1. **Wait for Event:** Wait for a clock edge or a specific handshake (e.g., `VALID` and `READY` both high).
2. **Capture Data:** Read the interface signals and store them in local variables or directly into a newly created `uvm_sequence_item`.
3. **Format Transaction:** Set the fields of the sequence item appropriately.
4. **Write to Port:** Call the `write()` method on the analysis port, passing the captured item.

## 5. Active vs Passive Agents
- **Active Agent:** Contains a Driver, Sequencer, and Monitor. Used when driving stimulus to the DUT.
- **Passive Agent:** Contains ONLY a Monitor. Used when observing an interface without driving it (e.g., monitoring an internal bus or an interface driven by another master).

## Next Steps
Now apply this knowledge by completing `axi_monitor.sv` in the `phase3_components` directory!
