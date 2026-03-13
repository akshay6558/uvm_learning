# Concept 3: Scoreboard Design

## 1. What is a UVM Scoreboard?
A UVM scoreboard (`uvm_scoreboard`) is the heart of a verification environment. It acts as the impartial judge, checking if the Device Under Test (DUT) behaved correctly according to its specification.

## 2. Core Scoreboard Responsibilities
The scoreboard compares two streams of data:
- **Expected Data:** This usually comes from a reference model, a predictor, or directly from the stimulus generator. It represents what *should* have happened.
- **Actual Data:** This comes from the monitor connected to the DUT's interface. It represents what *actually* happened.

## 3. Receiving Data using TLM Analysis FIFOs
Because transactions arrive asynchronously, a scoreboard needs a way to store them until it's ready to compare them.
We typically use `uvm_tlm_analysis_fifo`s.

- These FIFOs act like mailboxes. They implement the TLM analysis export interface, allowing them to connect directly to a monitor's analysis port.
- When the monitor calls `write()`, the item is automatically pushed into the FIFO.
- The scoreboard's `run_phase` can then pull items out using the `get()` method.

## 4. The Comparison Loop
The most common pattern for a simple scoreboard's `run_phase`:
```systemverilog
virtual task run_phase(uvm_phase phase);
  forever begin
    // 1. Wait for an expected item
    expected_fifo.get(exp_item);

    // 2. Wait for an actual item
    actual_fifo.get(act_item);

    // 3. Compare the two items
    if (exp_item.compare(act_item)) begin
      `uvm_info("SCOREBOARD", "Match found!", UVM_LOW)
    end else begin
      `uvm_error("SCOREBOARD", "Mismatch detected!")
    end
  end
endtask
```

## 5. Key Considerations
- **Order of Transactions:** Scoreboards inherently depend on the order in which transactions arrive. If the DUT reorders transactions (like out-of-order execution), simple FIFO comparisons will fail. In those cases, you need associative arrays or queues to match tags or IDs before comparing.
- **Out of Order Responses:** For protocols like AXI where read and write responses can be interleaved, careful management of transaction tracking is essential.

## Next Steps
Now apply this knowledge by completing `axi_scoreboard.sv` in the `phase3_components` directory!
