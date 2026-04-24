# Concept 5: Monitors and Analysis Ports

## What is a Monitor?

A monitor (`uvm_monitor`) is a passive component that observes activity on a physical interface, translates pin-level transitions into transaction-level objects, and broadcasts these objects to other components (like scoreboards or coverage collectors).

### Key Characteristics:
1. Extends `uvm_monitor`.
2. It is a `uvm_component`.
3. It **never** drives signals on the interface; it only samples them.
4. Uses `uvm_analysis_port` to broadcast transactions.

## Analysis Ports vs. Standard TLM Ports

Unlike the `seq_item_port` (which expects a 1-to-1 connection and a handshake), an `uvm_analysis_port` implements a **publish-subscribe** (observer) pattern.

- **Publisher (Monitor):** Calls `analysis_port.write(transaction)`.
- **Subscribers (Scoreboards, Coverage):** Implement a `write(transaction)` method.
- **Connection:** 1-to-many. The publisher doesn't care how many subscribers exist (even 0), and writing is non-blocking.

## Typical Monitor Loop

```systemverilog
class my_monitor extends uvm_monitor;
  uvm_analysis_port #(my_transaction) ap;
  virtual my_interface vif;

  // ... construction ...

  virtual task run_phase(uvm_phase phase);
    my_transaction tr;
    forever begin
      // 1. Wait for start of transaction on interface
      @(posedge vif.clk iff vif.valid === 1'b1);

      // 2. Create and populate transaction object
      tr = my_transaction::type_id::create("tr");
      tr.data = vif.data;

      // 3. Wait for end of transaction if necessary
      // ...

      // 4. Broadcast the transaction
      ap.write(tr);
    end
  endtask
endclass
```

## Notes Section:

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
