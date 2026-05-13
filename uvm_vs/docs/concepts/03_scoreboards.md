# Concept 3: Scoreboards

## What is a Scoreboard?
A scoreboard is a `uvm_component` that verifies the functional correctness of the DUT.

## Key Responsibilities
1. Receive transactions from monitors via Analysis Exports.
2. Implement a predictor/reference model to determine expected behavior.
3. Compare actual observed transactions against expected transactions.
4. Report mismatches (errors) or matches.

## Key Mechanisms
- `uvm_tlm_analysis_fifo` is often used to queue incoming transactions.
