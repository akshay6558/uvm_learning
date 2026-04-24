# Concept 6: Scoreboards and FIFOs

## What is a Scoreboard?

A scoreboard (`uvm_scoreboard`) is the primary checking mechanism in a UVM testbench. It receives transactions from monitors, predicts the expected behavior (using a reference model), and compares the actual output from the DUT against the expected output.

### Key Characteristics:
1. Extends `uvm_scoreboard` (or `uvm_component`).
2. Contains `uvm_analysis_export`s or uses `uvm_tlm_analysis_fifo`s to receive transactions.
3. Performs data checking and reports errors.

## The Analysis FIFO (`uvm_tlm_analysis_fifo`)

Because analysis ports write transactions immediately (non-blocking), but a scoreboard might need time to process them (or need to wait for a matching transaction on another interface), we use `uvm_tlm_analysis_fifo`.

A TLM Analysis FIFO acts as a buffer. It has an analysis export on the input side (to connect to a monitor) and standard TLM get/peek methods on the output side (for the scoreboard logic).

## Typical Scoreboard Architecture

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  // FIFOs to hold incoming transactions
  uvm_tlm_analysis_fifo #(my_transaction) exp_fifo; // Expected from Predictor/Master
  uvm_tlm_analysis_fifo #(my_transaction) act_fifo; // Actual from Slave

  // ... construction ...

  virtual task run_phase(uvm_phase phase);
    my_transaction exp_tr, act_tr;
    forever begin
      // Wait for a transaction in BOTH FIFOs
      exp_fifo.get(exp_tr);
      act_fifo.get(act_tr);

      // Compare them
      if (!exp_tr.compare(act_tr)) begin
        `uvm_error("SCB", $sformatf("Mismatch! Exp: %s, Act: %s", exp_tr.convert2string(), act_tr.convert2string()))
      end else begin
        `uvm_info("SCB", "Match!", UVM_MEDIUM)
      end
    end
  endtask
endclass
```

## Reference Models (Predictors)

In complex testbenches, the scoreboard is often split:
1. A **Predictor** component receives master transactions and generates the expected slave transactions based on architectural rules.
2. The **Comparator** (Scoreboard) simply takes expected and actual transactions from FIFOs and compares them.

## Notes Section:

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
