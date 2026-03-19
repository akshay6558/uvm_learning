# Concept 2: Scoreboard Basics

## What is a Scoreboard?

A **Scoreboard** in UVM is a verification component responsible for checking if the DUT (Device Under Test) behaves correctly. It does this by comparing the *actual* output from the DUT with the *expected* output from a reference model (predictor).

### Key Responsibilities:
1. Receive transactions from monitors (inputs and outputs).
2. Predict what the output *should* be based on the inputs.
3. Compare the actual outputs against the predicted expected outputs.
4. Report errors when mismatches occur.

## Key Components of a UVM Scoreboard

### 1. `uvm_analysis_export`
Analysis exports are used to receive transactions. Unlike regular ports, an export allows a single scoreboard component to receive transactions from multiple sources without blocking. We usually connect a `uvm_tlm_analysis_fifo` to the export.

```systemverilog
uvm_analysis_export #(axi_seq_item) act_export;
uvm_analysis_export #(axi_seq_item) exp_export;
```

### 2. `uvm_tlm_analysis_fifo`
This is a TLM (Transaction Level Modeling) FIFO that buffers incoming transactions. This decoupled approach allows the scoreboard to process transactions at its own pace without slowing down the monitors.

```systemverilog
uvm_tlm_analysis_fifo #(axi_seq_item) act_fifo;
uvm_tlm_analysis_fifo #(axi_seq_item) exp_fifo;
```

### 3. Comparison Logic
Usually implemented in a continuous loop inside the `run_phase`. It retrieves items from the FIFOs (which block until an item is available), performs the comparison, and reports results.

```systemverilog
virtual task run_phase(uvm_phase phase);
  axi_seq_item act_txn, exp_txn;
  forever begin
    act_fifo.get(act_txn);
    exp_fifo.get(exp_txn);
    if (!act_txn.compare(exp_txn)) begin
      `uvm_error("SCBD", "Mismatch detected!")
    end else begin
      `uvm_info("SCBD", "Match successful!", UVM_HIGH)
    end
  end
endtask
```

## Passive vs. Active
The scoreboard is a **passive** component. It never generates or drives stimulus; it only observes and checks. It receives copies of the transactions that were sent to/from the DUT.

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
