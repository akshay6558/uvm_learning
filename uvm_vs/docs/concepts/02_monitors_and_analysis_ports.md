# Concept 2: Monitors and Analysis Ports

## What is a Monitor?

A monitor is a passive observer in the UVM testbench. Unlike a driver, it never drives signals onto the bus. Its sole job is to **watch the bus signals, recognize protocol transactions (e.g., AXI read/write), package them into `uvm_sequence_item` objects, and broadcast them** to the rest of the testbench.

### Key Points:
1. Extends `uvm_monitor`.
2. Must have a virtual interface (`vif`) to access DUT signals.
3. Operates continuously in the `run_phase`.
4. Uses `uvm_analysis_port` to send transactions to other components (like Scoreboards or Coverage collectors).
5. Does NOT use TLM blocking interfaces like `get_next_item` (that's the sequencer's job).

## The Role of `uvm_analysis_port`

An analysis port is a special type of TLM (Transaction Level Modeling) port used for **broadcasting** transactions. Think of it like a radio transmitter.

*   **One-to-Many:** A single analysis port can be connected to zero, one, or multiple "listeners" (subscribers).
*   **Non-Blocking:** Calling `port.write(transaction)` will immediately broadcast the transaction to all connected listeners and return without blocking.
*   **Decoupled:** The monitor doesn't know or care who is listening. It just broadcasts.

## Monitor Lifecycle:

```
1. Build Phase:   Get virtual interface from config_db.
                  Instantiate the uvm_analysis_port.
2. Connect Phase: (Usually empty in a monitor).
3. Run Phase:     Loop forever:
                  - Wait for start condition (e.g., clock edge, valid signal).
                  - Sample signals.
                  - Create a transaction item.
                  - Populate item with sampled data.
                  - Broadcast item via analysis port `write()`.
```

## Example Flow (Conceptual AXI Monitor):

```systemverilog
class my_monitor extends uvm_monitor;
  `uvm_component_utils(my_monitor)

  virtual my_if vif;
  uvm_analysis_port #(my_transaction) ap; // The broadcaster

  function void build_phase(uvm_phase phase);
    // 1. Get interface
    if (!uvm_config_db#(virtual my_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "Virtual interface not found")

    // 2. Create the port
    ap = new("ap", this);
  endfunction

  task run_phase(uvm_phase phase);
    my_transaction tr;
    forever begin
      @(posedge vif.clk);
      // Wait for valid handshake (simplified)
      if (vif.valid && vif.ready) begin
        // 1. Create a new transaction object
        tr = my_transaction::type_id::create("tr");

        // 2. Sample data from bus
        tr.addr = vif.addr;
        tr.data = vif.data;
        tr.is_write = vif.we;

        // 3. Broadcast it!
        ap.write(tr);
      end
    end
  endtask
endclass
```

## Active vs. Passive Agents

A monitor exists in both Active and Passive agents.
*   **Active Agent:** Contains Driver, Sequencer, AND Monitor. (Used for driving stimulus).
*   **Passive Agent:** Contains ONLY the Monitor. (Used for observing another master driving the bus, e.g., in a multi-master system).

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
