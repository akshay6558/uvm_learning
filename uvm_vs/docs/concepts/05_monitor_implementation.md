# Concept 5: Monitor Implementation

## 👁️ What is a Monitor?

A monitor is a passive verification component responsible for observing activity on a bus or interface and converting that pin-level activity back into transaction-level objects (like `uvm_sequence_item`).

### Key Characteristics:
1. **Passive Observation:** It NEVER drives signals on the interface. It only samples them.
2. **Translation:** Converts signals (1s and 0s) back into meaningful transactions (Reads/Writes).
3. **Broadcasting:** Uses TLM (Transaction Level Modeling) Analysis Ports to send the captured transactions to other components like Scoreboards and Coverage Collectors.
4. **Clock-Synchronous:** Operates synchronously with the interface clock.

## 📡 The Analysis Port

Monitors use `uvm_analysis_port` to broadcast data. It's a one-to-many communication channel.

```mermaid
graph LR
    MON[Monitor] -->|analysis_port.write(item)| AP((Analysis Port))
    AP -->|item| SB[Scoreboard]
    AP -->|item| COV[Coverage]
    AP -->|item| LOG[Logger]
```

When a monitor captures a complete transaction, it calls `ap.write(item)`. Any component connected to that port receives a copy of the item.

## ⏱️ Sampling AXI Transactions

In AXI, data is transferred when both `VALID` and `READY` are high on a rising clock edge. A monitor's job is to look for these handshakes.

### Basic AXI Sampling Loop:

```systemverilog
virtual task run_phase(uvm_phase phase);
  axi_seq_item item;

  forever begin
    @(posedge vif.clk); // Wait for clock edge

    // Check for Write Address Handshake
    if (vif.awvalid && vif.awready) begin
      item = axi_seq_item::type_id::create("item");
      item.addr = vif.awaddr;
      item.write_enable = 1;

      // Now wait for Write Data Handshake
      wait_for_wdata(item);

      // Finally, broadcast the complete item
      ap.write(item);
    end
  end
endtask
```

## 🔄 Active vs. Passive Agents

Agents can be configured as `UVM_ACTIVE` or `UVM_PASSIVE`.

*   **Active Agent:** Contains a Sequencer, a Driver, and a Monitor. It drives stimulus AND observes the results.
*   **Passive Agent:** Contains ONLY a Monitor. It is used to observe interfaces driven by other components (e.g., internal bus nodes or output ports).

```systemverilog
// In Agent's build_phase
if (get_is_active() == UVM_ACTIVE) begin
  driver = axi_driver::type_id::create("driver", this);
  sequencer = axi_sequencer::type_id::create("sequencer", this);
end
// Monitor is ALWAYS created, active or passive
monitor = axi_monitor::type_id::create("monitor", this);
```

## 📝 Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
