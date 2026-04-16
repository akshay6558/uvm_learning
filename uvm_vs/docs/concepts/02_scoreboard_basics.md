# Scoreboards, Monitors, and Analysis Ports

## 1. What is a Scoreboard?
In a UVM environment, the **Scoreboard** (`uvm_scoreboard`) is the primary component responsible for verifying the correctness of the Design Under Test (DUT). It does this by comparing the actual output of the DUT against the expected output.

A scoreboard typically has two main functions:
1.  **Predicting:** It receives the stimulus going into the DUT and calculates what the expected output should be.
2.  **Checking:** It receives the actual output from the DUT and compares it against the predicted output.

## 2. What is a Monitor?
A **Monitor** (`uvm_monitor`) is a passive component that observes the signals on an interface, translates those pin-level signal changes into transaction-level objects (like an `axi_seq_item`), and broadcasts those objects to the rest of the environment (like the scoreboard or coverage collectors).

There are typically two types of monitors in a system:
-   **Master/Active Agent Monitor:** Observes the stimulus being driven into the DUT.
-   **Slave/Passive Agent Monitor:** Observes the response coming out of the DUT.

## 3. TLM Analysis Ports
To send transactions from the Monitor to the Scoreboard, we use Transaction Level Modeling (TLM), specifically **Analysis Ports**.

-   **`uvm_analysis_port`:** Used by the sender (the Monitor). It "broadcasts" the transaction. One analysis port can be connected to zero, one, or many receivers. It is non-blocking.
    -   *Method:* `port.write(transaction)`
-   **`uvm_analysis_imp`:** Used by the receiver (the Scoreboard). It receives the broadcasted transaction.
    -   *Implementation:* The component receiving the transaction MUST implement a function called `write(transaction)`.

### Example Flow
1.  The `axi_monitor` sees a completed AXI transaction on the bus.
2.  It creates an `axi_seq_item` containing the address, data, and response.
3.  It calls `item_collected_port.write(item)`.
4.  The environment connects the monitor's `item_collected_port` to the scoreboard's `analysis_export`.
5.  The scoreboard's `write_master(item)` or `write_slave(item)` function is automatically executed (depending on how the macros are defined for multiple ports), allowing the scoreboard to process the transaction.