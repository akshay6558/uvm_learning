# Concept 6: Scoreboard Design

## What is a Scoreboard?

The scoreboard is the component responsible for determining if the DUT is functioning correctly. It receives observed transactions from monitors, predicts the expected behavior (using a reference model), and compares the actual output against the expected output.

### Key Points:
1. Extends `uvm_scoreboard`.
2. Usually has one or more TLM Analysis Exports/FIFOs to receive transactions.
3. Contains a Reference Model (Predictor).
4. Contains a Comparator (Evaluator).

## Receiving Data (TLM FIFOs)

While a Monitor uses a `uvm_analysis_port` to send data, the Scoreboard must receive it. Since multiple transactions might arrive quickly, it's best practice to buffer them using a `uvm_tlm_analysis_fifo`.

```systemverilog
// Declaration
uvm_tlm_analysis_fifo #(my_item) item_fifo;

// Instantiation (in build_phase)
item_fifo = new("item_fifo", this);

// Retrieving (in run_phase)
item_fifo.get(item); // Blocking call until an item is available
```

## The Scoreboard Logic Loop

The scoreboard runs continuously in the `run_phase()`.

```systemverilog
virtual task run_phase(uvm_phase phase);
  my_item item;
  forever begin
    // 1. Retrieve item from FIFO
    item_fifo.get(item);

    // 2. Determine transaction type (e.g., read vs write)
    if (is_write(item)) begin
      // 3a. Update reference model
      update_memory(item.addr, item.wdata);
    end else begin
      // 3b. Predict expected output
      expected_data = get_from_memory(item.addr);

      // 4. Compare actual vs expected
      if (item.rdata == expected_data)
        `uvm_info(...) // PASS
      else
        `uvm_error(...) // FAIL
    end
  end
endtask
```

## In-Order vs. Out-of-Order Checking

*   **In-Order:** The scoreboard expects responses in the exact same order the requests were issued (e.g., standard FIFOs, simple pipelines).
*   **Out-of-Order:** Responses can return in any order. The scoreboard must use identifiers (like AXI IDs or addresses) to match responses to requests. An associative array (Hash Map) is usually used to store expected transactions until the actual response arrives.
