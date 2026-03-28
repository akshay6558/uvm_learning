# Concept 3: Scoreboard Architecture

## What is a UVM Scoreboard?

The **UVM Scoreboard** acts as the primary validation mechanism in a testbench. It continuously verifies that the Design Under Test (DUT) is behaving according to its specification.

A scoreboard typically has two distinct, independent tasks: **Prediction** and **Comparison**.

### 1. The Predictor
The predictor represents the "Golden Model" or the "Expected Behavior".
- It listens to inputs driven into the DUT (usually via an analysis port from an input monitor).
- It calculates the expected output based on the input stimulus.
- It saves these expected results (often in a queue or an associative array) for later comparison.

### 2. The Comparator
The comparator checks the actual DUT output against the predicted expectation.
- It listens to outputs produced by the DUT (usually via an analysis port from an output monitor).
- When an actual output arrives, it retrieves the corresponding expected output from the predictor's storage.
- It compares the two transactions and logs a pass (`uvm_info`) or a fail (`uvm_error`).

## Single-Port vs. Multi-Port Scoreboards

### Single-Port (e.g., Memory model)
If you only need to verify one interface's behavior (like checking if memory reads match memory writes), you might just have one `uvm_analysis_imp`.
- *Example:* An AXI memory scoreboard that maintains an internal memory array. It updates the array on writes and checks read data against the array on reads.

### Multi-Port (e.g., Router, FIFO)
For many designs, inputs and outputs are on different interfaces.
- The scoreboard needs multiple analysis exports (e.g., `in_export` and `out_export`).
- UVM requires a special macro (``uvm_analysis_imp_decl`) to handle multiple `write()` methods in the same class (e.g., `write_in()` and `write_out()`).

## Memory Models in UVM

For protocol verification like AXI, the scoreboard often acts as a memory model.
Instead of an external predictor, the "expected behavior" is simply that reading an address returns the last data written to that address.

```systemverilog
// Simple Associative Array Memory Model
int memory[int]; // Address -> Data mapping

virtual function void write(axi_seq_item item);
  if (item.write_enable) begin
    // Store data in memory model
    memory[item.addr] = item.wdata;
  end else begin
    // Compare DUT output against memory model
    if (memory.exists(item.addr)) begin
      if (item.rdata != memory[item.addr]) begin
        `uvm_error("SCB_FAIL", $sformatf("Mismatch at addr %0h: Expected %0h, Got %0h", item.addr, memory[item.addr], item.rdata))
      end else begin
        `uvm_info("SCB_PASS", $sformatf("Match at addr %0h: Data %0h", item.addr, item.rdata), UVM_LOW)
      end
    end else begin
      `uvm_warning("SCB_WARN", $sformatf("Read from uninitialized addr %0h", item.addr))
    end
  end
endfunction
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
