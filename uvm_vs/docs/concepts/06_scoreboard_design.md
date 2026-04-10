# Concept 06: Scoreboard Design

## What is a Scoreboard?

The Scoreboard is the brain of the testbench's checking mechanism. Its primary job is to determine if the Design Under Test (DUT) behaved correctly by comparing the actual output against the expected output.

## Core Responsibilities

1.  **Receive:** Collect transactions from the stimulus side (what went into the DUT).
2.  **Predict:** Determine what the DUT *should* have done. In a purely transactional environment (like checking an interface protocol), the expected data is often just the transaction sent by the Master.
3.  **Collect:** Receive transactions from the response side (what came out of the DUT).
4.  **Compare:** Check if the expected prediction matches the actual collection.
5.  **Report:** Keep statistics on matches and mismatches, and flag errors if they differ.

## Standard Architecture (In-Order Comparison)

The most common scoreboard architecture for simple, in-order protocols involves two TLM FIFOs.

```mermaid
graph TD
    subgraph Master Agent
        M_Mon[Master Monitor\n(Observes Requests)]
    end

    subgraph Slave Agent
        S_Mon[Slave Monitor\n(Observes Responses)]
    end

    subgraph Scoreboard
        M_Exp((Master Export)) --> M_FIFO[Master FIFO\n(Expected)]
        S_Exp((Slave Export)) --> S_FIFO[Slave FIFO\n(Actual)]

        M_FIFO -->|fifo.get()| Comp{Compare Logic}
        S_FIFO -->|fifo.get()| Comp

        Comp -->|Match| Pass[Increment Match Count]
        Comp -->|Mismatch| Fail[Increment Mismatch Count\nIssue uvm_error]
    end

    M_Mon -.->|env connect()| M_Exp
    S_Mon -.->|env connect()| S_Exp
```

## The Comparison Loop

The heart of the scoreboard is an infinite loop in the `run_phase`. Because `fifo.get()` is a blocking task, the loop will automatically wait until there is data in BOTH FIFOs before proceeding to the comparison step.

```systemverilog
task run_phase(uvm_phase phase);
  axi_seq_item exp_txn, act_txn;

  forever begin
    // 1. Wait for and get the expected transaction
    master_fifo.get(exp_txn);

    // 2. Wait for and get the actual transaction
    slave_fifo.get(act_txn);

    // 3. Compare them
    if (exp_txn.compare(act_txn)) begin
      // Match!
    end else begin
      // Mismatch! Error!
    end
  end
endtask
```

## Out-of-Order Execution (Advanced)

If a protocol allows out-of-order responses (like full AXI with different ID tags), simple FIFOs are not enough. If transaction A goes in first, but transaction B finishes first, an in-order scoreboard will wrongly compare Expected A with Actual B.

For out-of-order execution, we use associative arrays (hash maps) instead of FIFOs.

1.  Master sends TXN A (ID=1). Scoreboard stores it: `expected_map[1] = TXN A`.
2.  Slave finishes TXN B (ID=2). Scoreboard looks up: `expected_map[2]`. Compares them, then deletes entry 2.
3.  Slave finishes TXN A (ID=1). Scoreboard looks up: `expected_map[1]`. Compares them, then deletes entry 1.

*(Note: In Phase 3, we are focusing on the in-order FIFO approach to build the foundation.)*
