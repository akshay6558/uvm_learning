# Concept 3: Scoreboard Design

## What is a Scoreboard?

A Scoreboard is an essential UVM component that verifies the functional correctness of the Design Under Test (DUT).

### Primary Role
It monitors the inputs and outputs of the DUT, predicting the expected behavior based on a reference model, and comparing the predicted outputs against the actual DUT outputs.

### Key Responsibilities:
1.  **Collection:** Gathers transaction data from monitors via `uvm_analysis_export` and `uvm_tlm_analysis_fifo`.
2.  **Prediction:** Computes the expected outcome (golden reference) based on the input transactions.
3.  **Comparison:** Compares the predicted outcome with the actual output transactions from the DUT.
4.  **Reporting:** Logs matches (successes) and mismatches (errors) to help identify bugs.

## Scoreboard Architecture

```mermaid
graph TD
    A[Input Agent/Monitor] -->|uvm_analysis_port| B(Scoreboard Input FIFO)
    B -->|get()| C{Predictor / Reference Model}
    C -->|Expected Transaction| D(Comparator)

    E[Output Agent/Monitor] -->|uvm_analysis_port| F(Scoreboard Output FIFO)
    F -->|get()| D

    D -->|Match/Mismatch| G[UVM Reporter]
```

### Components of a Typical Scoreboard

1.  **Analysis Exports/FIFOs**:
    *   `uvm_analysis_export`: Receives transactions from monitors.
    *   `uvm_tlm_analysis_fifo`: Buffers the received transactions until the scoreboard is ready to process them. You need separate FIFOs for inputs (stimulus) and outputs (responses).

2.  **Predictor (Reference Model)**:
    *   This is the "brain" of the scoreboard. It models the *intended* behavior of the DUT.
    *   It takes the input transactions and calculates what the output *should* be.
    *   For a simple memory, the predictor might just be an associative array (`int mem[int]`) storing the data written to each address.

3.  **Comparator**:
    *   Retrieves the expected transaction from the predictor.
    *   Retrieves the actual transaction from the output FIFO.
    *   Compares the relevant fields (e.g., `data`, `response_status`).
    *   Uses `uvm_error` if they don't match, or `uvm_info` if they do.

## Handling In-Order vs. Out-of-Order Transactions

*   **In-Order:** The DUT processes and outputs transactions in the exact order they were received (e.g., a simple FIFO). The scoreboard can just compare the expected stream with the actual stream directly.
*   **Out-of-Order:** The DUT might reorder transactions (e.g., a memory controller prioritizing reads over writes, or an AXI interconnect handling responses out of order based on ID).
    *   **Solution:** The scoreboard needs to store expected transactions in a searchable data structure (like an associative array keyed by an ID or address) instead of a simple queue. When an actual output arrives, the scoreboard looks up the corresponding expected transaction using the key.

## Common Pitfalls

1.  **Memory Leaks:** If the DUT drops a transaction, the scoreboard might hold the expected transaction forever. Implement a mechanism (e.g., in the `check_phase`) to ensure all expected transactions were eventually matched.
2.  **Timing Dependencies:** Scoreboards should operate at the transaction level (TLM), not the signal level. Avoid relying on clock cycles or specific delays within the scoreboard logic.
3.  **Predictor Complexity:** Keep the predictor as simple as possible. If the predictor is as complex as the RTL, you risk introducing bugs into the testbench itself.
