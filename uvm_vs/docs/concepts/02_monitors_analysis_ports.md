# Concept 2: Monitors and Analysis Ports

## What is a Monitor?
A monitor is a passive `uvm_component` responsible for observing activity on a bus interface and converting signal-level activity into transaction-level objects (`uvm_sequence_item`).

Unlike a driver, a monitor **never drives** the bus. It only reads from it.

## Active vs Passive Agents
*   **Active Agent:** Contains a Driver, Sequencer, and Monitor. It drives traffic into the DUT.
*   **Passive Agent:** Contains ONLY a Monitor. It is used merely to observe traffic (e.g., checking outputs from the DUT).

## Analysis Ports
To send the observed transactions to other components (like Scoreboards or Coverage Collectors), Monitors use `uvm_analysis_port`.

### Why Analysis Ports?
*   **Broadcast Mechanism:** One port can connect to zero, one, or many components (publish-subscriber pattern).
*   **Non-blocking:** The `write()` method is a function, not a task. It executes in zero time and never blocks the monitor.
*   **Decoupling:** The monitor doesn't need to know who is listening. If nothing is connected, it simply drops the transaction harmlessly.

## Typical Monitor Flow
1.  **Wait for Reset/Synchronization:** Wait until the bus is active.
2.  **Observe Bus Signals:** Wait for valid protocol events (like AXI valid/ready handshakes).
3.  **Capture Data:** Sample the signals at the correct clock edge.
4.  **Create Transaction:** Pack the captured signals into a `uvm_sequence_item`.
5.  **Broadcast:** Call `analysis_port.write(transaction)`.

## Example
```systemverilog
class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  uvm_analysis_port #(axi_seq_item) ap;
  virtual axi_if vif;

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    ap = new("ap", this);
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "virtual interface must be set")
  endfunction

  task run_phase(uvm_phase phase);
    axi_seq_item item;
    forever begin
      // 1. Wait for valid handshake
      @(posedge vif.clk iff (vif.valid && vif.ready));

      // 2. Capture data
      item = axi_seq_item::type_id::create("item");
      item.addr = vif.addr;
      item.data = vif.data;

      // 3. Broadcast
      ap.write(item);
    end
  endtask
endclass
```
