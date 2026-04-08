# Concept 3: Scoreboard Architecture

## What is a Scoreboard?
A scoreboard is the "judge" in your verification environment. Its primary job is to determine if the DUT (Design Under Test) behaved correctly by comparing actual outputs against expected outputs.

## Anatomy of a UVM Scoreboard

A typical memory-mapped scoreboard (like for AXI) needs three main things:
1. A way to receive transactions (Analysis Exports).
2. A Reference Model (to know what *should* happen).
3. Comparison Logic (to check if actual matches expected).

### The Reference Model
For a protocol like AXI, the reference model is usually an associative array acting as a memory map:

```systemverilog
bit [31:0] expected_mem [*]; // Associative array: Address -> Data
```

When a WRITE happens, we update the model.
When a READ happens, we check the model.

### Flow Diagram

```mermaid
flowchart TD
    M[Monitor] -->|Broadcasts Transaction| S{Scoreboard write()}

    S -->|Write Enable == 1| W[Update Reference Model]
    W -->|expected_mem addr = wdata| EndW[Done]

    S -->|Write Enable == 0| R{Check Reference Model}

    R -->|Address Exists| C{Compare: expected == rdata?}
    C -->|Yes| P[Pass: Match!]
    C -->|No| F[Fail: Mismatch!]

    R -->|Address doesn't exist| U[Warning: Uninitialized Read]
```

## Handling Out-of-Order Transactions
In advanced protocols like AXI, transactions might finish out of order.
- A basic scoreboard handles transactions as they complete.
- An advanced scoreboard uses the AXI `ID` field to track independent streams of transactions and might employ queues to handle out-of-order completions.

*For our Foundation Phase, we assume in-order completion.*

## The Report Phase
The scoreboard is responsible for summarizing the test results at the end of simulation. This is done in the `report_phase`.

```systemverilog
virtual function void report_phase(uvm_phase phase);
  if (mismatches > 0)
    `uvm_error("SCB", "Test FAILED")
  else
    `uvm_info("SCB", "Test PASSED", UVM_NONE)
endfunction
```
