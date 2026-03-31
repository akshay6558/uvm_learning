# Concept 3: UVM Scoreboards

## What is a Scoreboard?

A scoreboard is the primary verification component responsible for determining if the Device Under Test (DUT) is behaving correctly. It acts as the "source of truth" in the testbench.

### Core Responsibilities:
1. **Receive:** Collect transactions from monitors (usually via analysis exports).
2. **Predict:** Calculate what the expected output should be based on the input stimulus.
3. **Compare:** Check the actual output from the DUT against the expected output.
4. **Report:** Generate errors/warnings if there are mismatches, and report overall pass/fail status.

## Scoreboard Architecture

```mermaid
graph TD
    A[Input Monitor] -->|Input Trans| B(Analysis Imp)
    B --> C[Predictor Model]
    C -->|Expected Trans| D{Comparator}
    E[Output Monitor] -->|Actual Trans| F(Analysis Imp)
    F -->|Actual Trans| D
    D -->|Match/Mismatch| G[Reporting]
```

## Key Components of a Scoreboard

### 1. TLM Exports
Receives data from monitors. See Concept 2 (Analysis Ports) for implementation details.

### 2. The Reference Model (Predictor)
This is a high-level software model (often written in SystemVerilog, C++, or SystemC) that mimics the expected behavior of the DUT.
- **Input:** Stimulus transactions.
- **Output:** Expected result transactions.

*Note: The reference model should NEVER use the same RTL code as the DUT. It must be an independent implementation to truly verify the logic.*

### 3. The Comparator
Compares the actual transaction (from the output monitor) against the expected transaction (from the predictor).
Often utilizes UVM's built-in transaction comparison methods:
- `actual_tr.compare(expected_tr)`

### 4. Storage (Queues / FIFOs)
Because inputs and outputs might not arrive at the exact same time (latency, pipelining), scoreboards need memory to store transactions.
- We typically use SystemVerilog queues (`my_transaction exp_queue[$];`) or `uvm_tlm_analysis_fifo`.

## Common Scoreboard Implementation Strategy: The "In-Order" Scoreboard

This is the simplest type of scoreboard. It assumes that for every input transaction, an output transaction will be generated in the exact same order.

```systemverilog
class simple_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(simple_scoreboard)

  // TLM Exports
  `uvm_analysis_imp_decl(_input)
  `uvm_analysis_imp_decl(_output)
  uvm_analysis_imp_input  #(input_tx, simple_scoreboard) in_export;
  uvm_analysis_imp_output #(output_tx, simple_scoreboard) out_export;

  // Storage for expected transactions
  output_tx expected_queue[$];

  // Predictor: Calculates expected output based on input
  virtual function void write_input(input_tx tr);
    output_tx exp_tr = output_tx::type_id::create("exp_tr");

    // Example Prediction Logic
    exp_tr.data = tr.a + tr.b; // Assuming DUT is an adder

    // Store in queue
    expected_queue.push_back(exp_tr);
  endfunction

  // Comparator: Compares actual against expected
  virtual function void write_output(output_tx actual_tr);
    output_tx expected_tr;

    if (expected_queue.size() == 0) begin
      `uvm_error("SCB", "Received output but expected queue is empty!")
      return;
    end

    // Get the oldest expected transaction
    expected_tr = expected_queue.pop_front();

    // Compare
    if (actual_tr.compare(expected_tr)) begin
      `uvm_info("SCB", "Match!", UVM_MEDIUM)
    end else begin
      `uvm_error("SCB", $sformatf("Mismatch! Expected: %s, Actual: %s",
                                  expected_tr.convert2string(), actual_tr.convert2string()))
    end
  endfunction

  // Check phase: Ensure no transactions are left pending at end of test
  function void check_phase(uvm_phase phase);
    if (expected_queue.size() > 0) begin
      `uvm_error("SCB", $sformatf("%0d expected transactions were never completed by DUT!", expected_queue.size()))
    end
  endfunction
endclass
```

## Out-of-Order Scoreboards
If the DUT can reorder responses (like in AXI out-of-order execution based on ID tags), you cannot use a simple queue. You must use associative arrays keyed by the transaction ID.

```systemverilog
// Associative array keyed by transaction ID
output_tx expected_array[int];

// In Predictor:
expected_array[tr.id] = exp_tr;

// In Comparator:
if (expected_array.exists(actual_tr.id)) begin
   // Compare and remove from array
   expected_array.delete(actual_tr.id);
end
```

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
