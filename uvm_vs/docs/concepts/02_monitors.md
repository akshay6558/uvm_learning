# Concept 2: Monitors

## What is a Monitor?
A monitor is a passive `uvm_component` responsible for observing activity on an interface and converting signal-level activity into transaction-level objects (`uvm_sequence_item`).

## Key Responsibilities
1. Extract signal data from the virtual interface.
2. Package data into a transaction object.
3. Broadcast the transaction via an Analysis Port (`uvm_analysis_port`) to other components (like scoreboards or coverage collectors).

## Differences from a Driver
- Monitors never drive signals; they only sample.
- Monitors are active even in passive agents.
