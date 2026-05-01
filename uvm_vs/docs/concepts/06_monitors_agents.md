# Concept 6: Monitors and Agents

## The Agent Architecture

An Agent is a container that encapsulates the Driver, Sequencer, and Monitor for a specific interface protocol (like AXI, APB, or PCIe).

### Active vs Passive Agents

An agent has an `is_active` configuration field (enum: `UVM_ACTIVE` or `UVM_PASSIVE`).

```mermaid
graph TD
    subgraph Active Agent
        S1[Sequencer] --> D1[Driver]
        D1 --> VIF1[Virtual Interface]
        M1[Monitor] --> VIF1
    end

    subgraph Passive Agent
        M2[Monitor] --> VIF2[Virtual Interface]
    end
```

*   **Active**: Driver and Sequencer are built. The agent actively drives traffic onto the bus.
*   **Passive**: Only the Monitor is built. The agent passively observes the bus without driving anything. Useful for connecting to internal interfaces or when another component (like an RTL master) is driving the bus.

## The Monitor

The Monitor's sole job is to passively sample pins on the virtual interface, reconstruct high-level transactions (like AXI packets), and broadcast them to the rest of the testbench (Scoreboards, Coverage collectors) via an Analysis Port.

### Key Rules for Monitors
1. **Never drive pins.** The monitor must strictly use inputs or sample outputs passively.
2. **Never change state.** The monitor should not influence the test sequence.
3. **Always broadcast.** Send observed transactions out via `uvm_analysis_port`.

### Monitor Implementation Flow
```systemverilog
task run_phase(uvm_phase phase);
  forever begin
    // 1. Wait for valid transaction on bus (e.g., AXI Valid/Ready handshake)
    wait(vif.awvalid && vif.awready);

    // 2. Sample data into a new transaction object
    req = axi_seq_item::type_id::create("req");
    req.addr = vif.awaddr;
    req.write_enable = 1'b1;

    // 3. Wait for data handshake
    wait(vif.wvalid && vif.wready);
    req.wdata = vif.wdata;

    // 4. Broadcast to Scoreboard
    item_collected_port.write(req);
  end
endtask
```