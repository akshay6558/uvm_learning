# Concept 2: Analysis Ports and Monitors

## What is a Monitor?
A monitor is a passive UVM component. Its sole job is to observe the signals on a virtual interface, assemble them into transactions (`uvm_sequence_item`), and broadcast those transactions to the rest of the testbench.

*   **Passive:** It *never* drives signals. It only samples them.
*   **Observer:** It represents what is *actually* happening on the bus, not what was *intended* to happen by a sequence.

## What is an Analysis Port?
An analysis port (`uvm_analysis_port`) is a TLM (Transaction Level Modeling) mechanism used for one-to-many communication.

*   A monitor uses an analysis port to "shout" that a transaction has occurred.
*   Any number of components (scoreboards, coverage collectors) can "subscribe" (connect) to this port to hear the shout.
*   If no one is listening, the monitor still shouts, and no error occurs. This is why it's great for passive observation.

## Implementation Flow:

1.  **Declare:**
    ```systemverilog
    uvm_analysis_port#(my_transaction) my_ap;
    ```
2.  **Instantiate (in build_phase):**
    ```systemverilog
    my_ap = new("my_ap", this);
    ```
3.  **Write (in run_phase, after assembling transaction):**
    ```systemverilog
    my_ap.write(collected_transaction);
    ```

## Why do we need monitors if drivers already know what they are sending?
1.  **Verification of physical level:** The driver might have a bug and send the wrong thing. The monitor verifies what actually hit the pins.
2.  **Coverage:** Monitors provide the actual transactions that happened, which is what we need to measure coverage.
3.  **Passive Mode:** An agent can be configured to be passive (no driver/sequencer). The monitor still works, observing another master on the bus.
