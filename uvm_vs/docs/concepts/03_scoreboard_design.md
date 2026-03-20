# Concept 3: Scoreboard Design

## What is a UVM Scoreboard?

A UVM Scoreboard is the component responsible for verifying the functional correctness of the Design Under Test (DUT). It compares the **expected** behavior with the **actual** observed behavior.

### Key Responsibilities:
1. **Receive Inputs:** Accept transactions from the verification environment (monitors, predictors).
2. **Process/Predict:** Calculate the expected output based on the input transactions (using a reference model or functional logic).
3. **Compare:** Match actual output transactions against the expected outputs.
4. **Report:** Issue errors or warnings if a mismatch occurs.

## TLM Exports and Analysis FIFOs

Scoreboards typically receive transactions from multiple sources (e.g., input monitors and output monitors). Since the `write()` method of an analysis port is a continuous stream, the scoreboard needs a way to store and manage these incoming transactions.

This is where `uvm_tlm_analysis_fifo` comes in. It provides an `analysis_export` to connect to a monitor's `analysis_port` and acts as a buffer.

### Scoreboard Architecture:

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(my_scoreboard)

  // 1. Exports to receive transactions from monitors
  uvm_analysis_export #(my_txn) exp_export;
  uvm_analysis_export #(my_txn) act_export;

  // 2. FIFOs to store the incoming transactions
  uvm_tlm_analysis_fifo #(my_txn) exp_fifo;
  uvm_tlm_analysis_fifo #(my_txn) act_fifo;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    // Initialize exports and FIFOs
    exp_export = new("exp_export", this);
    act_export = new("act_export", this);
    exp_fifo   = new("exp_fifo", this);
    act_fifo   = new("act_fifo", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    // 3. Connect the exports to the FIFOs
    exp_export.connect(exp_fifo.analysis_export);
    act_export.connect(act_fifo.analysis_export);
  endfunction

  virtual task run_phase(uvm_phase phase);
    my_txn exp_txn, act_txn;
    forever begin
      // 4. Wait for and retrieve transactions from the FIFOs
      exp_fifo.get(exp_txn);
      act_fifo.get(act_txn);

      // 5. Compare the transactions
      if (exp_txn.compare(act_txn)) begin
        `uvm_info("SCOREBOARD", "Match found!", UVM_LOW)
      end else begin
        `uvm_error("SCOREBOARD", $sformatf("Mismatch! Expected: %s, Actual: %s", exp_txn.sprint(), act_txn.sprint()))
      end
    end
  endtask
endclass
```

## The Comparison Logic

The heart of the scoreboard is the comparison logic. How you compare depends heavily on the DUT:

*   **In-Order (Strict FIFO):** The DUT processes data in the exact order it arrives. (The example above assumes this). You simply pop one expected transaction and one actual transaction and compare them.
*   **Out-of-Order (Associative Arrays):** The DUT might reorder transactions (e.g., an AXI interconnect or a network switch). You need to store expected transactions in a data structure (like an associative array keyed by transaction ID or address) and look them up when an actual transaction arrives.

## Best Practices

1.  **Use `compare()`:** Leverage the built-in `compare()` method of `uvm_object` if the transactions are directly comparable. This simplifies the checking logic.
2.  **Report Detailed Errors:** When a mismatch occurs, print as much context as possible. Show both the expected and actual transactions to aid debugging. Use `$sformatf` and the `sprint()` method.
3.  **End of Test Checks:** Implement the `check_phase` to verify that no expected transactions are left "hanging" in the scoreboard at the end of the simulation. If the `exp_fifo` is not empty when the test finishes, it means the DUT dropped or lost data.

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.