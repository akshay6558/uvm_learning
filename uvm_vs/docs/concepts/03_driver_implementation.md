# Concept 3: Driver Implementation

The Driver translates high-level UVM transaction objects into low-level pin wiggles on a Virtual Interface.

## Driver Lifecycle Flowchart

```mermaid
stateDiagram-v2
    [*] --> Init: run_phase starts
    Init --> WaitSeq: Drive reset state
    WaitSeq --> Fetch: seq_item_port.get_next_item(req)
    Fetch --> DrivePins: Wait for clock edge
    DrivePins --> WaitHandshake: Assert valid/data
    WaitHandshake --> DrivePins: Ready not asserted
    WaitHandshake --> Done: Ready asserted (Data captured)
    Done --> WaitSeq: seq_item_port.item_done()
```

## AXI Protocol Example (Write)

When driving AXI, timing is everything. You must adhere to the Valid/Ready handshake protocol.

1.  **Assert Signals**: Assert Address, Data, and Valid signals slightly *after* the clock edge (non-blocking assignments `<=` or clocked blocks).
2.  **Wait for Handshake**: Wait for the clock edge where both Valid and Ready are high simultaneously.
3.  **De-assert**: De-assert Valid and data immediately after the handshake.

```systemverilog
// Inside driver run_phase forever loop
seq_item_port.get_next_item(req);

// 1. Setup Phase
@(posedge vif.clk);
vif.awvalid <= 1'b1;
vif.awaddr  <= req.addr;
vif.wvalid  <= 1'b1;
vif.wdata   <= req.wdata;

// 2. Handshake Phase (Wait until slave is ready)
wait (vif.awready && vif.wready);
@(posedge vif.clk); // Wait for the edge where both are captured

// 3. Cleanup Phase
vif.awvalid <= 1'b0;
vif.wvalid  <= 1'b0;

seq_item_port.item_done();
```

## Proactive vs Reactive Drivers

*   **Master (Proactive) Driver**: Initiates transactions. Calls `get_next_item()`, drives pins, and waits for the DUT to respond. (e.g., AXI Master).
*   **Slave (Reactive) Driver**: Responds to transactions. Waits for DUT to assert pins, calls `get_next_item()` to get a response payload from the sequence, and drives the response pins. (e.g., AXI Slave).