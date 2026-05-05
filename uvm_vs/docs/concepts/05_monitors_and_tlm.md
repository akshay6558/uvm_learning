# Concept 5: Monitors and TLM

## What is a Monitor?

A UVM monitor is a passive component responsible for observing the physical interface signals, assembling them into transaction objects (sequence items), and broadcasting them to the rest of the testbench.

### Key Characteristics:
1.  Extends `uvm_monitor`.
2.  Contains a `virtual interface` handle to access DUT signals.
3.  Does **not** drive signals (only reads them).
4.  Uses TLM analysis ports to broadcast transactions.

## Monitors vs. Drivers

| Aspect | Driver | Monitor |
| :--- | :--- | :--- |
| **Role** | Active: drives stimulus to DUT | Passive: observes DUT behavior |
| **Data Flow** | Sequence -> Sequencer -> Driver -> DUT | DUT -> Monitor -> Scoreboard/Coverage |
| **Interface** | Read/Write access (usually) | Read-only access |

## TLM Analysis Ports

Transaction Level Modeling (TLM) in UVM provides a standardized way for components to communicate. Monitors specifically use **Analysis Ports** (`uvm_analysis_port`).

### Key Properties of Analysis Ports:
1.  **1-to-Many Broadcasting:** One monitor can send the same transaction to multiple destinations (e.g., a scoreboard and a coverage collector).
2.  **Non-blocking:** Writing to an analysis port does not block the execution of the monitor. If no one is listening, the transaction is simply dropped (fire and forget).

### How to Use TLM Ports in a Monitor:

1.  **Declaration:**
    ```systemverilog
    uvm_analysis_port #(my_transaction_type) ap;
    ```
2.  **Creation (in `build_phase`):**
    ```systemverilog
    ap = new("ap", this);
    ```
3.  **Writing (in `run_phase`):**
    ```systemverilog
    ap.write(txn_object);
    ```

## Example Monitor Flow

```systemverilog
task run_phase(uvm_phase phase);
  my_transaction_type txn;

  forever begin
    // 1. Wait for start of transaction (e.g., valid signal)
    @(posedge vif.clk iff vif.valid == 1);

    // 2. Create transaction object
    txn = my_transaction_type::type_id::create("txn");

    // 3. Sample signals into transaction fields
    txn.data = vif.data;
    txn.addr = vif.addr;

    // 4. Broadcast the transaction
    ap.write(txn);
  end
endtask
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
