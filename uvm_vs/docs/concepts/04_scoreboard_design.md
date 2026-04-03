# Concept 4: Scoreboard Design

## What is a Scoreboard?

The Scoreboard is the brain of the checking mechanism in a UVM testbench. Its primary job is to verify that the Device Under Test (DUT) behaved correctly by comparing actual output against expected output.

## Core Mechanisms

1. **Receive Inputs:** It receives transactions from monitors (via TLM analysis exports) attached to the DUT's inputs.
2. **Predict (Reference Model):** It calculates what the output *should* be based on the inputs.
3. **Receive Outputs:** It receives actual transactions from monitors attached to the DUT's outputs.
4. **Compare:** It compares the predicted output against the actual output and reports errors if they don't match.

## Common Data Structures for Scoreboards

Scoreboards need to store transactions temporarily while waiting for the corresponding output.

1. **Queues (`[$]`):**
   - **Use case:** In-order checking (FIFO behavior).
   - **Scenario:** The DUT outputs data in the exact same order it received it.
   - **Action:** Push expected data to the back; pop from the front when actual data arrives.

2. **Associative Arrays (Hash Maps):**
   - **Use case:** Out-of-order checking.
   - **Scenario:** The DUT might reorder transactions (e.g., AXI allows out-of-order responses based on IDs).
   - **Action:** Store expected data using a unique key (like transaction ID or Address). When actual data arrives, look it up by the key, compare, and delete it from the array.

## In-Order vs. Out-of-Order Example (AXI Context)

Imagine writing to addresses A, then B, then C.

*   **In-Order:** The responses *must* come back as Response(A), Response(B), Response(C). A queue is perfect here.
*   **Out-of-Order (AXI with IDs):** The responses might come back as Response(C), Response(A), Response(B). A queue would fail immediately. We need an associative array keyed by the AXI ID or the Address.

## Scoreboard Structure (Simple In-Order)

```systemverilog
class my_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(my_scoreboard)

  // 1. TLM Exports to receive data
  uvm_analysis_imp_expected#(my_transaction, my_scoreboard) expected_export;
  uvm_analysis_imp_actual#(my_transaction, my_scoreboard)   actual_export;

  // 2. Data structure for storage
  my_transaction expected_queue[$];

  // ... (build_phase to create exports) ...

  // 3. Receive expected data (from input monitor)
  virtual function void write_expected(my_transaction tr);
    expected_queue.push_back(tr);
  endfunction

  // 4. Receive actual data (from output monitor) and compare
  virtual function void write_actual(my_transaction actual_tr);
    my_transaction expected_tr;

    if (expected_queue.size() == 0) begin
      `uvm_error("SCB", "Received actual data, but expected queue is empty!")
      return;
    end

    expected_tr = expected_queue.pop_front();

    // The Compare Step
    if (actual_tr.data == expected_tr.data) begin
      `uvm_info("SCB", "MATCH PASS", UVM_LOW)
    end else begin
      `uvm_error("SCB", $sformatf("MISMATCH! Expected: %0h, Actual: %0h", expected_tr.data, actual_tr.data))
    end
  endfunction

  // 5. Check phase: Ensure no data is left hanging
  function void check_phase(uvm_phase phase);
    if (expected_queue.size() > 0) begin
      `uvm_error("SCB", $sformatf("%0d expected transactions never completed!", expected_queue.size()))
    end
  endfunction
endclass
```

*(Note: UVM requires macro magic `uvm_analysis_imp_decl` if a single component has multiple `uvm_analysis_imp` ports, because otherwise they would both try to define a function named `write()`.)*

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
