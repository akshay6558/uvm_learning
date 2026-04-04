# Concept 5: Scoreboard Basics

## What is a Scoreboard?
A scoreboard is a specialized verification component (extending `uvm_scoreboard`) whose primary responsibility is to check the functional correctness of the Design Under Test (DUT). It does this by comparing the actual output from the DUT against the expected output.

### Key Responsibilities:
1.  **Receive Actual Data**: Listen to monitors connected to the DUT's output interfaces.
2.  **Receive Expected Data**: Listen to the Predictor (Reference Model) which calculates what the output *should* be based on the input.
3.  **Compare**: Check if the actual data matches the expected data.
4.  **Report**: Log passing comparisons (optional but helpful for debug) and throw `uvm_error` or `uvm_fatal` for mismatches.

## Predictor vs Scoreboard
Often, beginners try to put the reference model logic *inside* the scoreboard. While possible, UVM best practices separate these:

-   **Predictor (Reference Model)**: Extending `uvm_subscriber` or `uvm_component`. It receives stimulus from the input monitor, mimics the DUT's internal logic/state, and *predicts* the output, wrapping it in a transaction to send to the Scoreboard.
-   **Scoreboard**: Purely a comparator. It takes transaction A (expected) and transaction B (actual) and compares them.

This separation makes the scoreboard reusable (it just compares objects of type T) and keeps the complex reference model logic isolated.

## Architecture
```
[Input Monitor] --(TLM Port)--> [Predictor] --(TLM Port)--> [Scoreboard]
                                                                ^
                                                                | (TLM Port)
[Output Monitor] -----------------------------------------------+
```

## Internal Structure of a Scoreboard
Since a scoreboard needs to receive data from two independent sources (Predictor and Output Monitor) which might arrive at different times, it typically uses FIFOs (First-In, First-Out queues) to buffer the transactions.

1.  **Analysis Exports**: To connect to the external analysis ports.
2.  **TLM FIFOs**: To store incoming expected and actual transactions.
3.  **Comparison Task**: A `run_phase` loop that blocks until both FIFOs have data, pops one from each, and compares them using the transaction's built-in `compare()` method.

## Important Note on Transaction Compare()
For the scoreboard to simply say `if (expected_tx.compare(actual_tx))`, your Sequence Item (transaction) class must properly implement the `do_compare()` function (or use field macros to automate it). If `compare()` isn't set up right, the scoreboard will either fail everything or pass everything!
