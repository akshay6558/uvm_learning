# Monitors and Analysis Ports

## What is a Monitor?
A monitor is a passive verification component. Its primary role is to observe the signals on the interface and construct transactions (sequence items) from them. Unlike a driver, a monitor **never** drives signals; it only samples them.

## The Role of a Monitor
- Samples interface signals at appropriate clock edges.
- Assembles signal-level activity into transaction-level objects (`uvm_sequence_item`).
- Checks protocol violations (optional, but good practice).
- Broadcasts the constructed transactions to other components (like scoreboards or coverage collectors).

## Analysis Ports
To broadcast transactions, monitors use a `uvm_analysis_port`.

### Key Characteristics:
1. **One-to-Many:** An analysis port can be connected to multiple receivers (subscribers/exports) simultaneously.
2. **Non-Blocking:** The `write()` method used to send transactions is non-blocking. The monitor does not wait for the receiver to process the transaction.
3. **Lossless Broadcast:** If there are no connected receivers, the transaction is simply dropped without causing errors.

### Implementation Pattern

```systemverilog
class my_monitor extends uvm_monitor;
  `uvm_component_utils(my_monitor)

  virtual my_if vif;
  uvm_analysis_port #(my_seq_item) ap; // 1. Declare the port

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Get virtual interface...
    ap = new("ap", this); // 2. Instantiate the port
  endfunction

  task run_phase(uvm_phase phase);
    my_seq_item item;
    forever begin
      // ... sample interface logic ...

      if (transaction_detected) begin
         item = my_seq_item::type_id::create("item");
         item.data = vif.data;

         ap.write(item); // 3. Broadcast the transaction
      end
    end
  endtask
endclass
```
