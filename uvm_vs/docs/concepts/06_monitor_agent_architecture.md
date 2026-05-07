# Concept 6: Monitor, Agent, & Driver Architecture

UVM organizes verification components into logical hierarchies. The fundamental unit of interaction with the DUT (Design Under Test) is the **Agent**.

## 1. The Agent
An Agent encapsulates all the components needed to verify a specific protocol (e.g., an AXI Agent, an I2C Agent).

**It typically contains:**
1. **Sequencer:** Routes transactions from sequences to the driver.
2. **Driver:** Converts transactions into physical pin wiggles.
3. **Monitor:** Observes physical pin wiggles and converts them back into transactions.

### Active vs. Passive Agents
- **Active Agent:** Drives stimulus. Contains Sequencer, Driver, and Monitor.
- **Passive Agent:** Only observes. Contains ONLY the Monitor. Used for checking protocols without interfering.

Controlled via the `is_active` configuration enum (e.g., `UVM_ACTIVE` or `UVM_PASSIVE`).

---

## 2. The Driver (Proactive)
The Driver sits at the edge of the UVM testbench, converting abstract `uvm_sequence_item` objects into bit-level signaling on the virtual interface.

**Flow:**
1. Calls `seq_item_port.get_next_item(req)` to pull a transaction.
2. Drives the virtual interface pins according to the protocol (e.g., asserts valid, waits for ready).
3. Calls `seq_item_port.item_done()` to notify the sequencer it finished.

```systemverilog
task run_phase(uvm_phase phase);
  forever begin
    seq_item_port.get_next_item(req);
    drive_to_bus(req); // Custom task to wiggle pins
    seq_item_port.item_done();
  end
endtask
```

---

## 3. The Monitor (Reactive/Passive)
The Monitor never drives the bus. It sits passively, watching the virtual interface. When it sees a valid protocol transaction complete (e.g., valid and ready are high simultaneously), it creates a transaction object, populates it, and broadcasts it to the rest of the testbench.

**Flow:**
1. Wait for protocol start condition on the bus.
2. Collect data bits over time.
3. Construct a `uvm_sequence_item`.
4. Broadcast via an `uvm_analysis_port.write(item)`.

```systemverilog
task run_phase(uvm_phase phase);
  forever begin
    // Wait for valid handshake
    @(posedge vif.clk iff (vif.valid && vif.ready));

    // Create and populate item
    item = axi_item::type_id::create("item");
    item.data = vif.data;
    item.addr = vif.addr;

    // Broadcast to Scoreboards and Coverage collectors
    ap.write(item);
  end
endtask
```
